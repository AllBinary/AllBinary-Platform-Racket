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

(define ScrollSelectionFormVericalDx%
  (class ItemIndexDx%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.form.ScrollSelectionFormVericalDx")
    (field [f_scrollSelectionForm JR.null])
    (define/override (jm_getDx_4 _index _item _dx _dy)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_scrollSelectionForm this) jm_getSelectedIndexForPointVerticalDx_4 _index _item _dx _dy)))))))
(define (ScrollSelectionFormVericalDx.jclassValue) ScrollSelectionFormVericalDx%)
(JR.registerType "ScrollSelectionFormVericalDx" ScrollSelectionFormVericalDx%)

(JR.registerClass! ScrollSelectionFormVericalDx% ItemIndexDx% #f)

(define (ScrollSelectionFormVericalDx.jinit_1 this _scrollSelectionForm)
  (ItemIndexDx.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_scrollSelectionForm this _scrollSelectionForm))))
(define (ScrollSelectionFormVericalDx.jnew_1 _scrollSelectionForm)
  (JR.clinitChain ItemIndexDx%)
  (define this (new ScrollSelectionFormVericalDx% [jclass "ScrollSelectionFormVericalDx"]))
  (ScrollSelectionFormVericalDx.jinit_1 this _scrollSelectionForm)
  this)



