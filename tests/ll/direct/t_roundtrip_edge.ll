target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"
$cd = comdat any
@a = global i32 0
@b = global i32 1
@ga = addrspace(1) externally_initialized global i32 5, section "s\22q", align 4
@tl = thread_local(localdynamic) global i32 0
@ptrs = global <2 x ptr> <ptr @a, ptr @b>
@arr = global [2 x [2 x i32]] [[2 x i32] [i32 1, i32 2], [2 x i32] zeroinitializer]
@nest = global { [2 x i8], { i32, ptr } } { [2 x i8] c"ab", { i32, ptr } { i32 3, ptr @a } }
@pk = global <{ i8, i32 }> <{ i8 1, i32 2 }>

define ptr addrspace(1) @f(<4 x ptr> %p, ptr %q) addrspace(0) section "t" comdat($cd) align 16 gc "shadow-stack" prefix i32 7 prologue i8 1 personality ptr @g {
entry:
  %v = getelementptr i8, <4 x ptr> %p, i64 1
  %w = getelementptr inbounds i32, <4 x ptr> %p, <4 x i64> <i64 0, i64 1, i64 2, i64 3>
  %c = alloca i32, i32 4, align 8, addrspace(5)
  %l = load atomic i32, ptr %q syncscope("agent") acquire, align 4
  store atomic volatile i32 %l, ptr %q release, align 4
  %r = atomicrmw volatile fadd ptr %q, float 1.0 syncscope("singlethread") monotonic, align 4
  %x = cmpxchg weak volatile ptr %q, i32 0, i32 1 acq_rel monotonic, align 4
  %iv = insertvalue { i32, { i32, i32 } } undef, i32 5, 1, 0
  %e = extractvalue { i32, { i32, i32 } } %iv, 1, 1
  %s = shufflevector <4 x ptr> %p, <4 x ptr> poison, <4 x i32> zeroinitializer
  %sv = add <vscale x 4 x i32> zeroinitializer, zeroinitializer
  %eq = call ptr @h(ptr dso_local_equivalent @g, ptr no_cfi @g)
  %fz = freeze i32 %e
  %fn = fneg nnan float 1.0
  %fc = fcmp fast olt float %fn, 0.0
  ret ptr addrspace(1) null
}

define void @g() personality ptr @g {
  invoke void @g() to label %ok unwind label %lp
ok:
  ret void
lp:
  %t = landingpad { ptr, i32 } cleanup catch ptr @a filter [2 x ptr] [ptr @a, ptr @b]
  resume { ptr, i32 } %t
}

declare ptr @h(ptr, ptr)

!llvm.dbg.cu = !{}
!0 = !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value)
!1 = !DITemplateValueParameter(name: "N", type: null, value: i32 3)
!2 = distinct !{!2, !3}
!3 = !{!"s", i32 1, null}
