; ModuleID = 'x'
$cd = comdat any
@g = global i32 0, comdat($cd), align 4, !dbg !9
@a = alias i32, ptr @g
%class.bm1 = type { [64 x double] }
%struct.Pair = type { [8 x i32], <4 x float>, double }

; Function Attrs: nounwind
define void @f(ptr %p) gc "statepoint-example" personality ptr @__gxx_personality_v0 {
entry:
  %1 = alloca %class.bm1, align 16
  %2 = zext nneg i32 1 to i64
  %3 = or disjoint i32 1, 2
  %4 = load double, ptr %p, align 8, !mykind !9
  store double %4, ptr %p, align 8
  %5 = getelementptr inbounds %class.bm1, ptr %1, i64 0, i32 0
  call void @h() #0 [ "deopt"() ]
  %6 = atomicrmw uinc_wrap ptr %p, i32 1 seq_cst, align 4
  %7 = invoke i32 @k(i32 %3) to label %ok unwind label %lp
ok:
  %8 = icmp slt i32 %3, 10
  br i1 %8, label %ok, label %done
lp:
  %9 = landingpad { ptr, i32 } cleanup
  resume { ptr, i32 } %9
done:
  %10 = phi i32 [ %3, %ok ], [ %3, %done ]
  indirectbr ptr %p, [label %ok, label %done]
}
declare void @h() #0
declare i32 @k(i32)
declare void @__gxx_personality_v0(...)
attributes #0 = { nounwind }
!llvm.module.flags = !{!12}
!9 = !{}
!10 = distinct !DISubprogram(name: "f", scope: !11, line: 12)
!12 = !{i32 1, !"x", i32 1}
!11 = !DIFile(filename: "a.c", directory: "/")
