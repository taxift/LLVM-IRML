@ba = global ptr blockaddress(@f, %bb)
@de = global ptr dso_local_equivalent @f
@nc = global ptr no_cfi @f
@sp = global <4 x i32> splat (i32 1)
define void @f(i32 %n, i32 %a, i32 %b) !dbg !5 {
entry:
  call void @llvm.dbg.value(metadata i32 %n, metadata !3, metadata !DIExpression(DW_OP_plus_uconst, 4)), !dbg !4
  call void @llvm.dbg.value(metadata !DIArgList(i32 %a, i32 %b), metadata !3, metadata !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value)), !dbg !4
  %t = call i1 @llvm.type.test(ptr null, metadata !"s")
  indirectbr ptr blockaddress(@f, %bb), [label %bb]
bb:
  ret void
}
uselistorder_bb @f, %bb, { 1, 0 }
declare void @llvm.dbg.value(metadata, metadata, metadata)
declare i1 @llvm.type.test(ptr, metadata)
!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!9}
!0 = distinct !DICompileUnit(language: DW_LANG_C99, file: !1, emissionKind: FullDebug)
!1 = !DIFile(filename: "a.c", directory: "/")
!5 = distinct !DISubprogram(name: "f", scope: !1, file: !1, line: 1, type: !6, unit: !0, spFlags: DISPFlagDefinition)
!6 = !DISubroutineType(types: !7)
!7 = !{}
!8 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!3 = !DILocalVariable(name: "n", scope: !5, file: !1, line: 1, type: !8)
!4 = !DILocation(line: 3, scope: !5)
!9 = !{i32 2, !"Debug Info Version", i32 3}
