#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;;  
;; Generated Code Do Not Modify
;; package org.allbinary.graphics.form

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./ItemIndexDx.rkt")
(provide (all-defined-out))
(provide (all-from-out "./ItemIndexDx.rkt"))

(define VerticalItemIndexDx%
  (class ItemIndexDx%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.form.VerticalItemIndexDx")
    (field [f_scrollCurrentSelectionForm JR.null])
    (define/override (jm_getDx_4 _index _item _dx _dy)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_scrollCurrentSelectionForm this) jm_getXVerticalForm_4 _index _item _dx _dy)))))))
(define (VerticalItemIndexDx.jclassValue) VerticalItemIndexDx%)
(JR.registerType "VerticalItemIndexDx" VerticalItemIndexDx%)

(JR.registerClass! VerticalItemIndexDx% ItemIndexDx% #f)

(define (VerticalItemIndexDx.jinit_1 this _scrollCurrentSelectionForm)
  (ItemIndexDx.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_scrollCurrentSelectionForm this _scrollCurrentSelectionForm))))
(define (VerticalItemIndexDx.jnew_1 _scrollCurrentSelectionForm)
  (JR.clinitChain ItemIndexDx%)
  (define this (new VerticalItemIndexDx% [jclass "VerticalItemIndexDx"]))
  (VerticalItemIndexDx.jinit_1 this _scrollCurrentSelectionForm)
  this)



