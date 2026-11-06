; Old spellings of memory attributes inside an attribute group.  The LLVM
; 18.1 parser accepts them and upgrades them to memory(...), but the 18.1
; printer never writes them, so they are not elements: every such word is
; reported as <unparsed> (section 18.6), the known function attributes
; around them are converted as usual.
define void @f() #0 {
  ret void
}

attributes #0 = { nounwind readnone readonly writeonly argmemonly inaccessiblememonly inaccessiblemem_or_argmemonly willreturn }
