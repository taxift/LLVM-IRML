; A memory attribute whose default kind follows a location (error, 14.5)
declare void @f() #0
attributes #0 = { memory(argmem: read, read) }
