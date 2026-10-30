%struct.P = type { i32, ptr addrspace(1) }
@g = global [4 x i32] [i32 1, i32 2, i32 3, i32 4], align 16
@vt = constant { [2 x ptr] } { [2 x ptr] [ptr null, ptr getelementptr inbounds ({ [2 x ptr] }, ptr @vt, i32 0, inrange i32 0, i32 1)] }, align 8
@pi = global i64 ptrtoint (ptr @g to i64)
@b = global i1 icmp eq (ptr @g, ptr null)
@s = global i64 add nuw (i64 ptrtoint (ptr @g to i64), i64 8)
@v = global <2 x i32> <i32 7, i32 8>
@pa = global ptr addrspace(1) null
@al = alias i32 (ptr addrspace(1), ...), ptr @f

define <2 x i32> @f(ptr addrspace(1) %p, <2 x ptr addrspace(3)> %vp, %struct.P %sp, ...) prologue { i8, i8 } { i8 1, i8 2 } personality ptr @pers {
entry:
  %a = load i32, ptr getelementptr inbounds ([4 x i32], ptr @g, i64 0, i64 1), align 4
  %v = add <2 x i32> <i32 1, i32 2>, <i32 3, i32 4>
  %w = insertelement <2 x i32> %v, i32 %a, i32 0
  %sh = shufflevector <2 x i32> %w, <2 x i32> poison, <2 x i32> <i32 1, i32 0>
  %e = extractvalue %struct.P %sp, 1
  %q = addrspacecast ptr addrspace(1) %e to ptr
  %c = icmp ne ptr %q, getelementptr (i8, ptr @g, i64 4)
  %ap = alloca ptr, align 8
  %va = va_arg ptr %ap, ptr addrspace(1)
  call void asm sideeffect alignstack inteldialect "mov eax, $0", "r,~{dirflag}"(i32 %a)
  store <2 x i32> <i32 5, i32 6>, ptr %ap, align 8
  switch i32 %a, label %done [
    i32 0, label %done
  ]
done:
  %ph = phi <2 x i32> [ %sh, %entry ], [ %sh, %entry ]
  ret <2 x i32> %ph
}
declare i32 @pers(...)
attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="all" "no-trapping-math"="true" "target-cpu"="x86-64" }
attributes #1 = { nocallback nofree memory(argmem: readwrite) allocsize(0) "uniform-work-group-size" vscale_range(1,16) }
