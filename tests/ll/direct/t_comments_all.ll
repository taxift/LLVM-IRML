; ModuleID = 'call.c'
; C01 before source_filename
source_filename = "call.c" ; C02 trail source_filename
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128" ; C03 trail datalayout
; C04 before triple
target triple = "x86_64-pc-linux-gnu" ; C05 trail triple

; C06 before module asm
module asm "nop" ; C07 trail module asm

; C08 before comdat
$cd = comdat any ; C09 trail comdat

; C10 before type
%T = type { i32 } ; C11 trail type

; C12 first of two
; C13 second of two
@g = global i32 0, comdat($cd) ; C14 trail global -- dashes ; semi "q" end-
@h = global ptr @g ; C15 trail h

; C37 before define (an ordinary comment, with the Function Attrs line)
; Function Attrs: noinline
define i32 @f(i32 %x) #0 { ; C16 trail define header
entry:                 ; C17 trail label
  ; C18 before add
  %a = add i32 %x, 1 ; C19 trail add
  switch i32 %a, label %d [ ; C20 trail switch first line
    ; C21 mid switch
    i32 0, label %d ; C22 trail continuation
  ] ; C23 trail closing bracket
d:                     ; preds = %entry, %entry
  %u = add i32 %a, 2
  %v = add i32 %a, 3
  ret i32 %a ; C24 trail ret
  ; C25 before uselistorder
  uselistorder i32 %a, { 3, 2, 1, 0 } ; C26 trail uselistorder
  ; C27 before close
} ; C28 trail close

; C29 before declare
declare void @ext() ; C30 trail declare

; C38 before define (an ordinary comment, no Function Attrs line)
define void @k() {
  %p = load ptr, ptr @h
  store i32 1, ptr @g
  ret void
}

; C31 before module uselistorder
uselistorder ptr @g, { 1, 0 } ; C32 trail module uselistorder

; C39 before attributes
attributes #0 = { noinline } ; C33 trail attributes

; C40 before named md
!llvm.ident = !{!0} ; C34 trail named md
; C41 before md
!0 = !{!"x"} ; C35 trail md
; C36 at end
