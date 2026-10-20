define void @f(i32 %a, ptr %p) {
entry:
  %1 = add i32 %a, 1
    #dbg_value(i32 %1, !3, !DIExpression(), !4)
    #dbg_declare(ptr %p, !5, !DIExpression(DW_OP_plus_uconst, 4), !4)
  store i32 %1, ptr %p, align 4
    #dbg_assign(i32 %1, !5, !DIExpression(), !6, ptr %p, !DIExpression(), !4)
    #dbg_value(!DIArgList(i32 %a, i32 %1), !3, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !4)
    #dbg_label(!7, !4)
  ret void
}
