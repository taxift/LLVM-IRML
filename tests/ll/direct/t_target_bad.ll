; LLVM 18.1 llvm-dis writes a named type in a target extension type
; parameter together with its body; llvm-as rejects the result, and the
; converter stops with an error (section 18.5).
%struct.S = type { i32 }

declare void @f(target("x", ptr addrspace(1), [4 x i32], %struct.S = type { i32 }, void, 3, 7))
