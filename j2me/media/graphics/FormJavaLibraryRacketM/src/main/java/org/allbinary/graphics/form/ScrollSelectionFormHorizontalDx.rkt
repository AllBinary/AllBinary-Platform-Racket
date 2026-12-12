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

(define ScrollSelectionFormHorizontalDx%
  (class ItemIndexDx%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.form.ScrollSelectionFormHorizontalDx")
    (field [f_scrollSelectionForm JR.null])
    (define/override (jm_getDx_4 _index _item _dx _dy)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_scrollSelectionForm this) jm_getSelectedIndexForPointHorizontalDx_4 _index _item _dx _dy)))))))
(define (ScrollSelectionFormHorizontalDx.jclassValue) ScrollSelectionFormHorizontalDx%)
(JR.registerType "ScrollSelectionFormHorizontalDx" ScrollSelectionFormHorizontalDx%)

(JR.registerClass! ScrollSelectionFormHorizontalDx% ItemIndexDx% #f)

(define (ScrollSelectionFormHorizontalDx.jinit_1 this _scrollSelectionForm)
  (ItemIndexDx.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_scrollSelectionForm this _scrollSelectionForm))))
(define (ScrollSelectionFormHorizontalDx.jnew_1 _scrollSelectionForm)
  (JR.clinitChain ItemIndexDx%)
  (define this (new ScrollSelectionFormHorizontalDx% [jclass "ScrollSelectionFormHorizontalDx"]))
  (ScrollSelectionFormHorizontalDx.jinit_1 this _scrollSelectionForm)
  this)



