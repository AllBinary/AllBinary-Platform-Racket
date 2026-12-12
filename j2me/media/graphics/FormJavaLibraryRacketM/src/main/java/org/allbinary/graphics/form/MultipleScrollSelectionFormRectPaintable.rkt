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
  "../../../../org/allbinary/graphics/paint/Paintable.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/graphics/paint/Paintable.rkt"))

(define MultipleScrollSelectionFormRectPaintable%
  (class Paintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.form.MultipleScrollSelectionFormRectPaintable")
    (field [f_multipleScrollSelectionForm JR.null])
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_multipleScrollSelectionForm this) jm_fillRect_1 _graphics))))))
(define (MultipleScrollSelectionFormRectPaintable.jclassValue) MultipleScrollSelectionFormRectPaintable%)
(JR.registerType "MultipleScrollSelectionFormRectPaintable" MultipleScrollSelectionFormRectPaintable%)

(JR.registerClass! MultipleScrollSelectionFormRectPaintable% Paintable% #f)

(define (MultipleScrollSelectionFormRectPaintable.jinit_1 this _multipleScrollSelectionForm)
  (Paintable.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_multipleScrollSelectionForm this _multipleScrollSelectionForm))))
(define (MultipleScrollSelectionFormRectPaintable.jnew_1 _multipleScrollSelectionForm)
  (JR.clinitChain Paintable%)
  (define this (new MultipleScrollSelectionFormRectPaintable% [jclass "MultipleScrollSelectionFormRectPaintable"]))
  (MultipleScrollSelectionFormRectPaintable.jinit_1 this _multipleScrollSelectionForm)
  this)



