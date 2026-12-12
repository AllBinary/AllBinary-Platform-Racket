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
  "./ItemIndexPaintable.rkt")
(provide (all-defined-out))
(provide (all-from-out "./ItemIndexPaintable.rkt"))

(define MultipleScrollSelectionFormHorizontalPaintable%
  (class ItemIndexPaintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.form.MultipleScrollSelectionFormHorizontalPaintable")
    (field [f_multipleScrollSelectionForm JR.null])
    (define/override (jm_paint_5 _graphics _index _item _dx _dy)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_multipleScrollSelectionForm this) jm_paintHorizontal_5 _graphics _index _item _dx _dy)))))))
(define (MultipleScrollSelectionFormHorizontalPaintable.jclassValue) MultipleScrollSelectionFormHorizontalPaintable%)
(JR.registerType "MultipleScrollSelectionFormHorizontalPaintable" MultipleScrollSelectionFormHorizontalPaintable%)

(JR.registerClass! MultipleScrollSelectionFormHorizontalPaintable% ItemIndexPaintable% #f)

(define (MultipleScrollSelectionFormHorizontalPaintable.jinit_1 this _multipleScrollSelectionForm)
  (ItemIndexPaintable.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_multipleScrollSelectionForm this _multipleScrollSelectionForm))))
(define (MultipleScrollSelectionFormHorizontalPaintable.jnew_1 _multipleScrollSelectionForm)
  (JR.clinitChain ItemIndexPaintable%)
  (define this (new MultipleScrollSelectionFormHorizontalPaintable% [jclass "MultipleScrollSelectionFormHorizontalPaintable"]))
  (MultipleScrollSelectionFormHorizontalPaintable.jinit_1 this _multipleScrollSelectionForm)
  this)



