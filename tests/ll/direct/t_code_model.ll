@a = global i32 0, code_model "tiny"
@b = global i32 0, code_model "small"
@c = global i32 0, code_model "kernel"
@d = global i32 0, code_model "medium"
@e = dso_local global i32 0, section ".data.x", code_model "large", align 4
