@g = external global target("spirv.Event")
@h = global target("spirv.DeviceEvent") zeroinitializer

declare void @use(target("spirv.Image", i8, 1), target("x", void, i32, 0, 1))

define target("spirv.Event") @f(target("spirv.Image", i8, 1) %img, i1 %c, ptr %p) {
entry:
  %a = alloca target("spirv.Event"), align 8
  %l = load target("spirv.Event"), ptr %a, align 8
  store target("spirv.Event") %l, ptr %a, align 8
  %s = select i1 %c, target("spirv.Event") %l, target("spirv.Event") zeroinitializer
  call void @use(target("spirv.Image", i8, 1) %img, target("x", void, i32, 0, 1) poison)
  br label %next

next:                                             ; preds = %entry
  %q = phi target("spirv.Event") [ %s, %entry ]
  ret target("spirv.Event") %q
}

declare void @use2(target("x", ptr addrspace(1), [4 x i32], { i32, i8 }, <2 x i8>, void, 3, 7), target("y", 5))
