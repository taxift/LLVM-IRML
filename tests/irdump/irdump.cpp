// irdump: read a .ll file with the LLVM 18.1 libraries and write, as JSON,
// what LLVM holds for it after parsing.  check_semantics.py compares this
// with what the LLVM-IRML XML of the same file says (read by the rules of
// the specification).  Nothing here uses the converter or the reverse
// converter, and no value is taken from the text of the .ll file: every
// operand is taken through the LLVM API by its role (pointer operand, value
// operand, true value, ...).  Only leaves (a type, a value name, a simple
// constant, a metadata node body) are printed by LLVM itself.
//
// Build:  see tests/irdump/build.sh
#include "llvm/ADT/StringExtras.h"
#include "llvm/IR/Constants.h"
#include "llvm/IR/DebugInfoMetadata.h"
#include "llvm/IR/Function.h"
#include "llvm/IR/GlobalAlias.h"
#include "llvm/IR/GlobalIFunc.h"
#include "llvm/IR/GlobalVariable.h"
#include "llvm/IR/IRPrintingPasses.h"
#include "llvm/IR/InlineAsm.h"
#include "llvm/IR/Instructions.h"
#include "llvm/IR/LLVMContext.h"
#include "llvm/IR/Metadata.h"
#include "llvm/IR/Module.h"
#include "llvm/IR/ModuleSlotTracker.h"
#include "llvm/IR/Operator.h"
#include "llvm/IR/TypeFinder.h"
#include "llvm/IRReader/IRReader.h"
#include "llvm/Support/JSON.h"
#include "llvm/Support/ModRef.h"
#include "llvm/Support/SourceMgr.h"
#include "llvm/Support/raw_ostream.h"
#include <map>
#include <set>

using namespace llvm;
using json::Array;
using json::Object;

static const Module *Mod;
static ModuleSlotTracker *MST;
static std::map<std::string, std::string> NumberedTypes; // printed form -> %N
static SmallVector<StringRef, 8> MDKinds;
static SmallVector<StringRef, 8> SyncScopes;
static std::vector<const MDNode *> NodeQueue;
static std::set<const MDNode *> NodeSeen;

static void noteNode(const Metadata *MD) {
  if (auto *N = dyn_cast_or_null<MDNode>(MD))
    if (NodeSeen.insert(N).second)
      NodeQueue.push_back(N);
}

// A type as LLVM prints it.  LLVM prints an identified struct type without a
// name by its address when it has no module at hand, so those are replaced by
// the number the IR writer gives them (%0, %1, ... in the order of TypeFinder).
static std::string tyStr(Type *T) {
  std::string S;
  raw_string_ostream OS(S);
  T->print(OS, false, true);
  OS.flush();
  for (auto &KV : NumberedTypes) {
    size_t Pos = 0;
    while ((Pos = S.find(KV.first, Pos)) != std::string::npos) {
      S.replace(Pos, KV.first.size(), KV.second);
      Pos += KV.second.size();
    }
  }
  return S;
}

static std::string esc(StringRef S) {
  std::string R;
  raw_string_ostream OS(R);
  printEscapedString(S, OS);
  return OS.str();
}

// A value as an operand, without its type: %x, @g, 1, null, c"..", !3, ...
static std::string opnd(const Value *V) {
  std::string S;
  raw_string_ostream OS(S);
  V->printAsOperand(OS, false, *MST);
  return OS.str();
}

static std::string mdOpnd(const Metadata *MD) {
  std::string S;
  raw_string_ostream OS(S);
  MD->printAsOperand(OS, *MST, Mod);
  return OS.str();
}

static json::Value val(const Value *V);
static json::Value tv(const Value *V) {
  return Object{{"t", tyStr(V->getType())}, {"v", val(V)}};
}

static Array fmf(const User *U) {
  Array A;
  auto *FP = dyn_cast<FPMathOperator>(U);
  if (!FP)
    return A;
  FastMathFlags F = FP->getFastMathFlags();
  if (F.isFast()) {
    A.push_back("fast");
    return A;
  }
  if (F.allowReassoc()) A.push_back("reassoc");
  if (F.noNaNs()) A.push_back("nnan");
  if (F.noInfs()) A.push_back("ninf");
  if (F.noSignedZeros()) A.push_back("nsz");
  if (F.allowReciprocal()) A.push_back("arcp");
  if (F.allowContract()) A.push_back("contract");
  if (F.approxFunc()) A.push_back("afn");
  return A;
}

static Array maskOf(ArrayRef<int> M) {
  Array A;
  for (int X : M)
    A.push_back(X);
  return A;
}

// The part shared by an instruction and a constant expression of the same
// opcode.  Returns false when the opcode is not handled here.
static bool opRecord(const User *U, unsigned Opc, Object &O) {
  Array Fl = fmf(U);
  if (auto *OB = dyn_cast<OverflowingBinaryOperator>(U)) {
    if (OB->hasNoUnsignedWrap()) Fl.push_back("nuw");
    if (OB->hasNoSignedWrap()) Fl.push_back("nsw");
  }
  if (auto *PE = dyn_cast<PossiblyExactOperator>(U))
    if (PE->isExact()) Fl.push_back("exact");
  if (auto *PD = dyn_cast<PossiblyDisjointInst>(U))
    if (PD->isDisjoint()) Fl.push_back("disjoint");
  if (auto *NN = dyn_cast<PossiblyNonNegInst>(U))
    if (NN->hasNonNeg()) Fl.push_back("nneg");
  if (auto *G = dyn_cast<GEPOperator>(U))
    if (G->isInBounds()) Fl.push_back("inbounds");
  O["flags"] = std::move(Fl);

  if (Instruction::isBinaryOp(Opc)) {
    O["ty"] = tyStr(U->getOperand(0)->getType());
    O["a"] = val(U->getOperand(0));
    O["b"] = val(U->getOperand(1));
    return true;
  }
  if (Instruction::isCast(Opc)) {
    O["a"] = tv(U->getOperand(0));
    O["to"] = tyStr(U->getType());
    return true;
  }
  switch (Opc) {
  case Instruction::FNeg:
    O["a"] = tv(U->getOperand(0));
    return true;
  case Instruction::ICmp:
  case Instruction::FCmp: {
    CmpInst::Predicate P = isa<ConstantExpr>(U)
        ? (CmpInst::Predicate)cast<ConstantExpr>(U)->getPredicate()
        : cast<CmpInst>(U)->getPredicate();
    O["pred"] = CmpInst::getPredicateName(P).str();
    O["ty"] = tyStr(U->getOperand(0)->getType());
    O["a"] = val(U->getOperand(0));
    O["b"] = val(U->getOperand(1));
    return true;
  }
  case Instruction::GetElementPtr: {
    auto *G = cast<GEPOperator>(U);
    O["srcty"] = tyStr(G->getSourceElementType());
    O["ptr"] = tv(G->getPointerOperand());
    Array Idx;
    for (auto I = G->idx_begin(), E = G->idx_end(); I != E; ++I)
      Idx.push_back(tv(*I));
    O["idx"] = std::move(Idx);
    if (auto IR = G->getInRangeIndex())
      O["inrange"] = (int64_t)*IR;
    else
      O["inrange"] = nullptr;
    return true;
  }
  case Instruction::Select:
    O["c"] = tv(U->getOperand(0));
    O["t"] = tv(U->getOperand(1));
    O["f"] = tv(U->getOperand(2));
    return true;
  case Instruction::ExtractElement:
    O["vec"] = tv(U->getOperand(0));
    O["idx"] = tv(U->getOperand(1));
    return true;
  case Instruction::InsertElement:
    O["vec"] = tv(U->getOperand(0));
    O["elt"] = tv(U->getOperand(1));
    O["idx"] = tv(U->getOperand(2));
    return true;
  case Instruction::ShuffleVector: {
    O["a"] = tv(U->getOperand(0));
    O["b"] = tv(U->getOperand(1));
    ArrayRef<int> M = isa<ConstantExpr>(U)
        ? cast<ConstantExpr>(U)->getShuffleMask()
        : cast<ShuffleVectorInst>(U)->getShuffleMask();
    O["mask"] = maskOf(M);
    O["scalable"] = isa<ScalableVectorType>(U->getType());
    return true;
  }
  }
  return false;
}

static json::Value mdValue(const Metadata *MD) {
  if (auto *VM = dyn_cast<ValueAsMetadata>(MD))
    return Object{{"mdv", tv(VM->getValue())}};
  if (auto *AL = dyn_cast<DIArgList>(MD)) {
    Array A;
    for (auto *VM : AL->getArgs())
      A.push_back(tv(VM->getValue()));
    return Object{{"arglist", std::move(A)}};
  }
  noteNode(MD);
  if (auto *N = dyn_cast<MDNode>(MD))
    for (const MDOperand &Op : N->operands())
      noteNode(Op.get());
  return mdOpnd(MD);
}

static json::Value val(const Value *V) {
  if (auto *CE = dyn_cast<ConstantExpr>(V)) {
    Object O{{"ce", CE->getOpcodeName()}};
    if (!opRecord(CE, CE->getOpcode(), O))
      O["unhandled"] = true;
    return std::move(O);
  }
  if (auto *CA = dyn_cast<ConstantAggregate>(V)) {
    Array E;
    for (const Use &Op : CA->operands())
      E.push_back(tv(Op.get()));
    return Object{{"agg", std::move(E)}};
  }
  if (auto *CD = dyn_cast<ConstantDataSequential>(V)) {
    if (isa<ConstantDataArray>(CD) && cast<ConstantDataArray>(CD)->isString())
      return opnd(V);
    Array E;
    for (unsigned I = 0, N = CD->getNumElements(); I != N; ++I)
      E.push_back(tv(CD->getElementAsConstant(I)));
    return Object{{"agg", std::move(E)}};
  }
  if (auto *BA = dyn_cast<BlockAddress>(V)) {
    // The block belongs to another function than the one whose local
    // numbers are loaded, so its name is taken directly.
    const BasicBlock *BB = BA->getBasicBlock();
    std::string Name;
    if (BB->hasName()) {
      raw_string_ostream OS(Name);
      OS << '%';
      printLLVMNameWithoutPrefix(OS, BB->getName());
    } else {
      ModuleSlotTracker T(Mod);
      T.incorporateFunction(*BA->getFunction());
      Name = "%" + std::to_string(T.getLocalSlot(BB));
    }
    return Object{{"blockaddress", Array{opnd(BA->getFunction()), Name}}};
  }
  if (auto *D = dyn_cast<DSOLocalEquivalent>(V))
    return Object{{"dso_local_equivalent", opnd(D->getGlobalValue())}};
  if (auto *N = dyn_cast<NoCFIValue>(V))
    return Object{{"no_cfi", opnd(N->getGlobalValue())}};
  if (auto *MV = dyn_cast<MetadataAsValue>(V))
    return mdValue(MV->getMetadata());
  if (auto *IA = dyn_cast<InlineAsm>(V))
    return Object{{"asm", Object{
        {"sideeffect", IA->hasSideEffects()},
        {"alignstack", IA->isAlignStack()},
        {"inteldialect", IA->getDialect() == InlineAsm::AD_Intel},
        {"unwind", IA->canThrow()},
        {"asm_string", esc(IA->getAsmString())},
        {"constraints", esc(IA->getConstraintString())}}}};
  return opnd(V);
}

static const char *modref(ModRefInfo MR) {
  switch (MR) {
  case ModRefInfo::NoModRef: return "none";
  case ModRefInfo::Ref: return "read";
  case ModRefInfo::Mod: return "write";
  case ModRefInfo::ModRef: return "readwrite";
  }
  return "?";
}

static json::Value attr(Attribute A) {
  if (A.isStringAttribute())
    return Object{{"k", esc(A.getKindAsString())},
                  {"sv", esc(A.getValueAsString())}};
  Attribute::AttrKind K = A.getKindAsEnum();
  std::string Name = Attribute::getNameFromAttrKind(K).str();
  if (A.isTypeAttribute())
    return Object{{"n", Name},
                  {"ty", A.getValueAsType() ? json::Value(tyStr(A.getValueAsType()))
                                            : json::Value(nullptr)}};
  if (A.isEnumAttribute())
    return Object{{"n", Name}};
  switch (K) {
  case Attribute::Memory: {
    MemoryEffects ME = A.getMemoryEffects();
    return Object{{"n", Name},
                  {"mem", Array{modref(ME.getModRef(IRMemLocation::Other)),
                                modref(ME.getModRef(IRMemLocation::ArgMem)),
                                modref(ME.getModRef(IRMemLocation::InaccessibleMem))}}};
  }
  case Attribute::AllocSize: {
    auto P = A.getAllocSizeArgs();
    return Object{{"n", Name},
                  {"pair", Array{(int64_t)P.first,
                                 P.second ? json::Value((int64_t)*P.second)
                                          : json::Value(nullptr)}}};
  }
  case Attribute::VScaleRange: {
    auto Max = A.getVScaleRangeMax();
    return Object{{"n", Name},
                  {"pair", Array{(int64_t)A.getVScaleRangeMin(),
                                 (int64_t)(Max ? *Max : 0)}}};
  }
  case Attribute::UWTable:
    return Object{{"n", Name},
                  {"uw", A.getUWTableKind() == UWTableKind::Sync ? "sync" : "async"}};
  case Attribute::NoFPClass:
  case Attribute::AllocKind:
    return Object{{"n", Name}, {"s", A.getAsString()}};
  default:
    return Object{{"n", Name}, {"i", (int64_t)A.getValueAsInt()}};
  }
}

static Array attrs(AttributeSet AS) {
  Array R;
  for (Attribute A : AS)
    R.push_back(attr(A));
  return R;
}

static Array mdAttachments(
    const SmallVectorImpl<std::pair<unsigned, MDNode *>> &MDs) {
  Array R;
  for (auto &P : MDs) {
    noteNode(P.second);
    R.push_back(Array{("!" + MDKinds[P.first]).str(), mdOpnd(P.second)});
  }
  return R;
}

static std::string syncScope(SyncScope::ID ID) {
  if (ID == SyncScope::System)
    return "";
  return esc(SyncScopes[ID]);
}

static json::Value optAlign(MaybeAlign A) {
  if (A)
    return (int64_t)A->value();
  return nullptr;
}

// The keyword the IR writer prints for a calling convention ("" for ccc).
// The table of the IR writer is not public, so a declaration with that
// calling convention is printed and the keyword is cut out of it.
static std::string ccName(CallingConv::ID CC) {
  static std::map<unsigned, std::string> Cache;
  auto It = Cache.find(CC);
  if (It != Cache.end())
    return It->second;
  LLVMContext C;
  Module M("cc", C);
  Function *F = Function::Create(FunctionType::get(Type::getVoidTy(C), false),
                                 GlobalValue::ExternalLinkage, "x", &M);
  F->setCallingConv(CC);
  std::string S;
  raw_string_ostream OS(S);
  F->print(OS);
  OS.flush();
  StringRef R(S);
  size_t B = R.find("declare ") + 8, E = R.find("void @x");
  std::string Name = R.substr(B, E - B).trim().str();
  return Cache[CC] = Name;
}

static const char *linkage(GlobalValue::LinkageTypes L) {
  switch (L) {
  case GlobalValue::ExternalLinkage: return "external";
  case GlobalValue::PrivateLinkage: return "private";
  case GlobalValue::InternalLinkage: return "internal";
  case GlobalValue::LinkOnceAnyLinkage: return "linkonce";
  case GlobalValue::LinkOnceODRLinkage: return "linkonce_odr";
  case GlobalValue::WeakAnyLinkage: return "weak";
  case GlobalValue::WeakODRLinkage: return "weak_odr";
  case GlobalValue::CommonLinkage: return "common";
  case GlobalValue::AppendingLinkage: return "appending";
  case GlobalValue::ExternalWeakLinkage: return "extern_weak";
  case GlobalValue::AvailableExternallyLinkage: return "available_externally";
  }
  return "?";
}

static void globalValueCommon(const GlobalValue &GV, Object &O) {
  O["name"] = opnd(&GV);
  O["linkage"] = linkage(GV.getLinkage());
  O["dso"] = GV.isDSOLocal() && !GV.isImplicitDSOLocal() ? "dso_local"
           : !GV.isDSOLocal() && GV.isImplicitDSOLocal() ? "dso_preemptable" : "";
  O["vis"] = GV.getVisibility() == GlobalValue::HiddenVisibility ? "hidden"
           : GV.getVisibility() == GlobalValue::ProtectedVisibility ? "protected" : "";
  O["dll"] = GV.getDLLStorageClass() == GlobalValue::DLLImportStorageClass ? "dllimport"
           : GV.getDLLStorageClass() == GlobalValue::DLLExportStorageClass ? "dllexport" : "";
  switch (GV.getThreadLocalMode()) {
  case GlobalValue::NotThreadLocal: O["tls"] = nullptr; break;
  case GlobalValue::GeneralDynamicTLSModel: O["tls"] = ""; break;
  case GlobalValue::LocalDynamicTLSModel: O["tls"] = "localdynamic"; break;
  case GlobalValue::InitialExecTLSModel: O["tls"] = "initialexec"; break;
  case GlobalValue::LocalExecTLSModel: O["tls"] = "localexec"; break;
  }
  O["unnamed_addr"] = GV.hasGlobalUnnamedAddr() ? "unnamed_addr"
                    : GV.hasAtLeastLocalUnnamedAddr() ? "local_unnamed_addr" : "";
  O["as"] = (int64_t)GV.getAddressSpace();
  O["partition"] = GV.hasPartition() ? json::Value(esc(GV.getPartition()))
                                     : json::Value(nullptr);
}

static void globalObjectCommon(const GlobalObject &GO, Object &O) {
  O["section"] = GO.hasSection() ? json::Value(esc(GO.getSection()))
                                 : json::Value(nullptr);
  O["comdat"] = GO.hasComdat() ? json::Value(GO.getComdat()->getName().str())
                               : json::Value(nullptr);
  O["plain_name"] = GO.getName().str();
  O["align"] = optAlign(GO.getAlign());
  SmallVector<std::pair<unsigned, MDNode *>, 4> MDs;
  GO.getAllMetadata(MDs);
  O["md"] = mdAttachments(MDs);
}

static json::Value bbRef(const BasicBlock *BB) { return opnd(BB); }

static Object instruction(const Instruction &I) {
  Object O{{"op", I.getOpcodeName()}};
  O["out"] = I.getType()->isVoidTy() ? json::Value(nullptr)
                                     : json::Value(opnd(&I));
  SmallVector<std::pair<unsigned, MDNode *>, 4> MDs;
  I.getAllMetadata(MDs);
  O["md"] = mdAttachments(MDs);

  if (opRecord(&I, I.getOpcode(), O))
    return O;

  if (auto *AI = dyn_cast<AllocaInst>(&I)) {
    O["aty"] = tyStr(AI->getAllocatedType());
    O["count"] = tv(AI->getArraySize());
    O["align"] = (int64_t)AI->getAlign().value();
    O["as"] = (int64_t)AI->getAddressSpace();
    O["inalloca"] = AI->isUsedWithInAlloca();
    O["swifterror"] = AI->isSwiftError();
  } else if (auto *LI = dyn_cast<LoadInst>(&I)) {
    O["ty"] = tyStr(LI->getType());
    O["ptr"] = tv(LI->getPointerOperand());
    O["align"] = (int64_t)LI->getAlign().value();
    O["volatile"] = LI->isVolatile();
    O["ordering"] = LI->isAtomic() ? toIRString(LI->getOrdering()) : "";
    O["syncscope"] = syncScope(LI->getSyncScopeID());
  } else if (auto *SI = dyn_cast<StoreInst>(&I)) {
    O["val"] = tv(SI->getValueOperand());
    O["ptr"] = tv(SI->getPointerOperand());
    O["align"] = (int64_t)SI->getAlign().value();
    O["volatile"] = SI->isVolatile();
    O["ordering"] = SI->isAtomic() ? toIRString(SI->getOrdering()) : "";
    O["syncscope"] = syncScope(SI->getSyncScopeID());
  } else if (auto *CB = dyn_cast<CallBase>(&I)) {
    if (auto *CI = dyn_cast<CallInst>(CB)) {
      switch (CI->getTailCallKind()) {
      case CallInst::TCK_None: O["tail"] = ""; break;
      case CallInst::TCK_Tail: O["tail"] = "tail"; break;
      case CallInst::TCK_MustTail: O["tail"] = "musttail"; break;
      case CallInst::TCK_NoTail: O["tail"] = "notail"; break;
      }
      O["in_vararg_fn"] = CI->getFunction()->isVarArg();
    }
    O["cc"] = ccName(CB->getCallingConv());
    AttributeList AL = CB->getAttributes();
    O["retattrs"] = attrs(AL.getRetAttrs());
    O["fnattrs"] = attrs(AL.getFnAttrs());
    FunctionType *FT = CB->getFunctionType();
    O["retty"] = tyStr(FT->getReturnType());
    Array PT;
    for (Type *T : FT->params())
      PT.push_back(tyStr(T));
    O["fn_params"] = std::move(PT);
    O["fn_vararg"] = FT->isVarArg();
    O["callee"] = val(CB->getCalledOperand());
    O["callee_as"] = (int64_t)CB->getCalledOperand()->getType()->getPointerAddressSpace();
    Array Args;
    for (unsigned A = 0, N = CB->arg_size(); A != N; ++A) {
      Object AO = *tv(CB->getArgOperand(A)).getAsObject();
      AO["attrs"] = attrs(AL.getParamAttrs(A));
      Args.push_back(std::move(AO));
    }
    O["args"] = std::move(Args);
    Array Bundles;
    for (unsigned B = 0, N = CB->getNumOperandBundles(); B != N; ++B) {
      OperandBundleUse BU = CB->getOperandBundleAt(B);
      Array In;
      for (const Use &U : BU.Inputs)
        In.push_back(tv(U.get()));
      Bundles.push_back(Object{{"tag", esc(BU.getTagName())}, {"args", std::move(In)}});
    }
    O["bundles"] = std::move(Bundles);
    if (auto *II = dyn_cast<InvokeInst>(CB)) {
      O["normal"] = bbRef(II->getNormalDest());
      O["unwind"] = bbRef(II->getUnwindDest());
    } else if (auto *CBR = dyn_cast<CallBrInst>(CB)) {
      O["fallthrough"] = bbRef(CBR->getDefaultDest());
      Array Ind;
      for (unsigned D = 0, N = CBR->getNumIndirectDests(); D != N; ++D)
        Ind.push_back(bbRef(CBR->getIndirectDest(D)));
      O["indirects"] = std::move(Ind);
    }
  } else if (auto *RI = dyn_cast<ReturnInst>(&I)) {
    O["val"] = RI->getReturnValue() ? tv(RI->getReturnValue()) : json::Value(nullptr);
  } else if (auto *BI = dyn_cast<BranchInst>(&I)) {
    if (BI->isConditional()) {
      O["cond"] = tv(BI->getCondition());
      O["iftrue"] = bbRef(BI->getSuccessor(0));
      O["iffalse"] = bbRef(BI->getSuccessor(1));
    } else {
      O["dest"] = bbRef(BI->getSuccessor(0));
    }
  } else if (auto *SW = dyn_cast<SwitchInst>(&I)) {
    O["cond"] = tv(SW->getCondition());
    O["default"] = bbRef(SW->getDefaultDest());
    Array Cases;
    for (auto &C : SW->cases())
      Cases.push_back(Array{tv(C.getCaseValue()), bbRef(C.getCaseSuccessor())});
    O["cases"] = std::move(Cases);
  } else if (auto *IB = dyn_cast<IndirectBrInst>(&I)) {
    O["addr"] = tv(IB->getAddress());
    Array D;
    for (unsigned K = 0, N = IB->getNumDestinations(); K != N; ++K)
      D.push_back(bbRef(IB->getDestination(K)));
    O["dests"] = std::move(D);
  } else if (auto *PN = dyn_cast<PHINode>(&I)) {
    O["ty"] = tyStr(PN->getType());
    Array In;
    for (unsigned K = 0, N = PN->getNumIncomingValues(); K != N; ++K)
      In.push_back(Array{val(PN->getIncomingValue(K)), bbRef(PN->getIncomingBlock(K))});
    O["incomings"] = std::move(In);
  } else if (auto *EV = dyn_cast<ExtractValueInst>(&I)) {
    O["agg"] = tv(EV->getAggregateOperand());
    Array Idx;
    for (unsigned X : EV->indices()) Idx.push_back((int64_t)X);
    O["indices"] = std::move(Idx);
  } else if (auto *IV = dyn_cast<InsertValueInst>(&I)) {
    O["agg"] = tv(IV->getAggregateOperand());
    O["val"] = tv(IV->getInsertedValueOperand());
    Array Idx;
    for (unsigned X : IV->indices()) Idx.push_back((int64_t)X);
    O["indices"] = std::move(Idx);
  } else if (auto *RMW = dyn_cast<AtomicRMWInst>(&I)) {
    O["operation"] = AtomicRMWInst::getOperationName(RMW->getOperation()).str();
    O["ptr"] = tv(RMW->getPointerOperand());
    O["val"] = tv(RMW->getValOperand());
    O["volatile"] = RMW->isVolatile();
    O["ordering"] = toIRString(RMW->getOrdering());
    O["syncscope"] = syncScope(RMW->getSyncScopeID());
    O["align"] = (int64_t)RMW->getAlign().value();
  } else if (auto *CX = dyn_cast<AtomicCmpXchgInst>(&I)) {
    O["ptr"] = tv(CX->getPointerOperand());
    O["cmp"] = tv(CX->getCompareOperand());
    O["new"] = tv(CX->getNewValOperand());
    O["weak"] = CX->isWeak();
    O["volatile"] = CX->isVolatile();
    O["success"] = toIRString(CX->getSuccessOrdering());
    O["failure"] = toIRString(CX->getFailureOrdering());
    O["syncscope"] = syncScope(CX->getSyncScopeID());
    O["align"] = (int64_t)CX->getAlign().value();
  } else if (auto *FI = dyn_cast<FenceInst>(&I)) {
    O["ordering"] = toIRString(FI->getOrdering());
    O["syncscope"] = syncScope(FI->getSyncScopeID());
  } else if (auto *LP = dyn_cast<LandingPadInst>(&I)) {
    O["ty"] = tyStr(LP->getType());
    O["cleanup"] = LP->isCleanup();
    Array Cl;
    for (unsigned K = 0, N = LP->getNumClauses(); K != N; ++K)
      Cl.push_back(Array{LP->isCatch(K) ? "catch" : "filter", tv(LP->getClause(K))});
    O["clauses"] = std::move(Cl);
  } else if (auto *CS = dyn_cast<CatchSwitchInst>(&I)) {
    O["within"] = opnd(CS->getParentPad());
    Array H;
    for (const BasicBlock *BB : CS->handlers()) H.push_back(bbRef(BB));
    O["handlers"] = std::move(H);
    O["unwind"] = CS->hasUnwindDest() ? bbRef(CS->getUnwindDest()) : json::Value(nullptr);
  } else if (auto *FP = dyn_cast<FuncletPadInst>(&I)) {
    O["within"] = opnd(FP->getParentPad());
    Array A;
    for (unsigned K = 0, N = FP->arg_size(); K != N; ++K)
      A.push_back(tv(FP->getArgOperand(K)));
    O["args"] = std::move(A);
  } else if (auto *CR = dyn_cast<CatchReturnInst>(&I)) {
    O["from"] = opnd(CR->getCatchPad());
    O["dest"] = bbRef(CR->getSuccessor());
  } else if (auto *CLR = dyn_cast<CleanupReturnInst>(&I)) {
    O["from"] = opnd(CLR->getCleanupPad());
    O["unwind"] = CLR->hasUnwindDest() ? bbRef(CLR->getUnwindDest()) : json::Value(nullptr);
  } else if (auto *VA = dyn_cast<VAArgInst>(&I)) {
    O["a"] = tv(VA->getPointerOperand());
    O["ty"] = tyStr(VA->getType());
  } else if (isa<FreezeInst>(&I) || isa<ResumeInst>(&I)) {
    O["a"] = tv(I.getOperand(0));
  } else if (isa<UnreachableInst>(&I)) {
  } else {
    O["unhandled"] = true;
  }
  return O;
}

static Object function(const Function &F) {
  MST->incorporateFunction(F);
  Object O;
  globalValueCommon(F, O);
  globalObjectCommon(F, O);
  O["decl"] = F.isDeclaration();
  O["cc"] = ccName(F.getCallingConv());
  AttributeList AL = F.getAttributes();
  O["retattrs"] = attrs(AL.getRetAttrs());
  O["fnattrs"] = attrs(AL.getFnAttrs());
  O["retty"] = tyStr(F.getReturnType());
  Array Params;
  for (const Argument &A : F.args())
    Params.push_back(Object{{"t", tyStr(A.getType())},
                            {"name", opnd(&A)},
                            {"attrs", attrs(AL.getParamAttrs(A.getArgNo()))}});
  O["params"] = std::move(Params);
  O["vararg"] = F.isVarArg();
  O["gc"] = F.hasGC() ? json::Value(esc(F.getGC())) : json::Value(nullptr);
  O["prefix"] = F.hasPrefixData() ? tv(F.getPrefixData()) : json::Value(nullptr);
  O["prologue"] = F.hasPrologueData() ? tv(F.getPrologueData()) : json::Value(nullptr);
  O["personality"] = F.hasPersonalityFn() ? tv(F.getPersonalityFn()) : json::Value(nullptr);
  Array Blocks;
  bool First = true;
  for (const BasicBlock &BB : F) {
    Object B;
    // The IR writer prints no label line for an entry block without a name.
    B["label"] = First && !BB.hasName() ? json::Value(nullptr) : json::Value(opnd(&BB));
    First = false;
    Array Insts;
    for (const Instruction &I : BB)
      Insts.push_back(instruction(I));
    B["insts"] = std::move(Insts);
    Blocks.push_back(std::move(B));
  }
  O["blocks"] = std::move(Blocks);
  return O;
}

static Object globalVariable(const GlobalVariable &GV) {
  Object O;
  globalValueCommon(GV, O);
  globalObjectCommon(GV, O);
  O["kind"] = GV.isConstant() ? "constant" : "global";
  O["externally_initialized"] = GV.isExternallyInitialized();
  O["ty"] = tyStr(GV.getValueType());
  O["init"] = GV.hasInitializer() ? val(GV.getInitializer()) : json::Value(nullptr);
  O["attrs"] = attrs(GV.getAttributes());
  if (auto CM = GV.getCodeModel()) {
    switch (*CM) {
    case CodeModel::Tiny: O["code_model"] = "tiny"; break;
    case CodeModel::Small: O["code_model"] = "small"; break;
    case CodeModel::Kernel: O["code_model"] = "kernel"; break;
    case CodeModel::Medium: O["code_model"] = "medium"; break;
    case CodeModel::Large: O["code_model"] = "large"; break;
    }
  } else {
    O["code_model"] = nullptr;
  }
  Array San;
  if (GV.hasSanitizerMetadata()) {
    auto MD = GV.getSanitizerMetadata();
    if (MD.NoAddress) San.push_back("no_sanitize_address");
    if (MD.NoHWAddress) San.push_back("no_sanitize_hwaddress");
    if (MD.Memtag) San.push_back("sanitize_memtag");
    if (MD.IsDynInit) San.push_back("sanitize_address_dyninit");
  }
  O["sanitizers"] = std::move(San);
  return O;
}

// A metadata node: a tuple is taken apart by its operands, any other node
// (DILocation, DISubprogram, ...) is given as LLVM prints its body.
static Object node(const MDNode *N) {
  Object O{{"name", mdOpnd(N)}, {"distinct", N->isDistinct()}};
  if (auto *T = dyn_cast<MDTuple>(N)) {
    Array E;
    for (const MDOperand &Op : T->operands()) {
      const Metadata *MD = Op.get();
      if (!MD)
        E.push_back("null");
      else if (auto *VM = dyn_cast<ValueAsMetadata>(MD))
        E.push_back(tv(VM->getValue()));
      else {
        noteNode(MD);
        E.push_back(mdOpnd(MD));
      }
    }
    O["tuple"] = std::move(E);
  } else {
    for (const MDOperand &Op : N->operands())
      noteNode(Op.get());
    std::string S;
    raw_string_ostream OS(S);
    N->print(OS, *MST, Mod);
    OS.flush();
    StringRef R(S);
    size_t P = R.find(" = ");
    R = R.substr(P + 3);
    R.consume_front("distinct ");
    O["body"] = R.str();
  }
  return O;
}

int main(int argc, char **argv) {
  if (argc != 2) {
    errs() << "usage: irdump FILE.ll\n";
    return 2;
  }
  LLVMContext Ctx;
  SMDiagnostic Err;
  std::unique_ptr<Module> M = parseIRFile(argv[1], Err, Ctx);
  if (!M) {
    Err.print("irdump", errs());
    return 1;
  }
  Mod = M.get();
  ModuleSlotTracker Tracker(Mod);
  MST = &Tracker;
  M->getMDKindNames(MDKinds);
  Ctx.getSyncScopeNames(SyncScopes);

  Object Out;
  Out["source_filename"] = esc(M->getSourceFileName());
  Out["datalayout"] = esc(M->getDataLayoutStr());
  Out["triple"] = esc(M->getTargetTriple());
  Out["prog_as"] = (int64_t)M->getDataLayout().getProgramAddressSpace();

  // Module-level inline assembly, one entry for each line.
  Array Asm;
  {
    StringRef A = M->getModuleInlineAsm();
    while (!A.empty()) {
      auto P = A.split('\n');
      Asm.push_back(esc(P.first));
      A = P.second;
    }
  }
  Out["module_asm"] = std::move(Asm);

  // Identified struct types; the ones without a name get the numbers of the
  // IR writer.
  Array Types;
  {
    TypeFinder TF;
    TF.run(*M, false);
    unsigned Next = 0;
    std::vector<StructType *> All;
    for (StructType *ST : TF) {
      if (ST->isLiteral())
        continue;
      if (ST->getName().empty()) {
        std::string P;
        raw_string_ostream OS(P);
        ST->print(OS, false, true);
        NumberedTypes[OS.str()] = "%" + std::to_string(Next++);
      }
      All.push_back(ST);
    }
    for (StructType *ST : All) {
      Object T{{"name", tyStr(ST)}, {"opaque", ST->isOpaque()},
               {"packed", !ST->isOpaque() && ST->isPacked()}};
      Array Mem;
      if (!ST->isOpaque())
        for (Type *E : ST->elements())
          Mem.push_back(tyStr(E));
      T["members"] = std::move(Mem);
      Types.push_back(std::move(T));
    }
  }
  Out["types"] = std::move(Types);

  Array Comdats;
  for (auto &KV : M->getComdatSymbolTable()) {
    const char *K = "?";
    switch (KV.second.getSelectionKind()) {
    case Comdat::Any: K = "any"; break;
    case Comdat::ExactMatch: K = "exactmatch"; break;
    case Comdat::Largest: K = "largest"; break;
    case Comdat::NoDeduplicate: K = "nodeduplicate"; break;
    case Comdat::SameSize: K = "samesize"; break;
    }
    Comdats.push_back(Array{KV.first().str(), K});
  }
  Out["comdats"] = std::move(Comdats);

  Array Globals;
  for (const GlobalVariable &GV : M->globals())
    Globals.push_back(globalVariable(GV));
  Out["globals"] = std::move(Globals);

  Array Aliases;
  for (const GlobalAlias &GA : M->aliases()) {
    Object O;
    globalValueCommon(GA, O);
    O["kind"] = "alias";
    O["ty"] = tyStr(GA.getValueType());
    O["target"] = tv(GA.getAliasee());
    Aliases.push_back(std::move(O));
  }
  Out["aliases"] = std::move(Aliases);

  Array IFuncs;
  for (const GlobalIFunc &GI : M->ifuncs()) {
    Object O;
    globalValueCommon(GI, O);
    O["kind"] = "ifunc";
    O["ty"] = tyStr(GI.getValueType());
    O["target"] = tv(GI.getResolver());
    IFuncs.push_back(std::move(O));
  }
  Out["ifuncs"] = std::move(IFuncs);

  Array Funcs;
  for (const Function &F : *M)
    Funcs.push_back(function(F));
  Out["functions"] = std::move(Funcs);

  Array Named;
  for (const NamedMDNode &N : M->named_metadata()) {
    Array Ops;
    for (const MDNode *Op : N.operands()) {
      noteNode(Op);
      Ops.push_back(mdOpnd(Op));
    }
    std::string Name;
    raw_string_ostream OS(Name);
    OS << '!';
    printEscapedString(N.getName(), OS);
    Named.push_back(Object{{"name", OS.str()}, {"nodes", std::move(Ops)}});
  }
  Out["named_metadata"] = std::move(Named);

  // Every node reached from the module, each given once.
  Object Nodes;
  for (size_t I = 0; I < NodeQueue.size(); ++I) {
    const MDNode *N = NodeQueue[I];
    if (isa<DIExpression>(N) || isa<DIArgList>(N))
      continue;                       // printed in place, never as !N
    Object O = node(N);
    std::string Name = O["name"].getAsString()->str();
    Nodes[Name] = std::move(O);
  }
  Out["nodes"] = std::move(Nodes);

  outs() << json::Value(std::move(Out)) << "\n";
  return 0;
}
