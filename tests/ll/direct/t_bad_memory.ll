; A memory attribute whose default kind follows a location (wrong input, section 6.3, section 18.5)
declare void @f() #0
attributes #0 = { memory(argmem: read, read) }
