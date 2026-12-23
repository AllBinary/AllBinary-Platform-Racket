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
;; package org.allbinary.game.displayable.canvas

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/graphics/form/ScrollCurrentSelectionForm.rkt")
(lazy-require ["../../../../../org/allbinary/graphics/form/FormTypeFactory.rkt" (FormTypeFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/graphics/form/ScrollCurrentSelectionForm.rkt"))

(define PreGameScrollSelectionForm%
  (class ScrollCurrentSelectionForm%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.displayable.canvas.PreGameScrollSelectionForm")
    (inherit/super jm_init_2)
    (define/public (jm_init_1 _rectangle)
    (let ()
      (let/ec jreturn
        (super jm_init_2 _rectangle (JR.get-field f_TEMP_HORIZONTAL_FORM (FormTypeFactory.jm_getInstance_0))))))))
(define (PreGameScrollSelectionForm.jclassValue) PreGameScrollSelectionForm%)
(JR.registerType "PreGameScrollSelectionForm" PreGameScrollSelectionForm%)

(JR.registerClass! PreGameScrollSelectionForm% ScrollCurrentSelectionForm% #f)

(define (PreGameScrollSelectionForm.jinit_5 this _title _items _formPaintableFactory _backgroundBasicColor _foregroundBasicColor)
  (ScrollCurrentSelectionForm.jinit_8 this _title _items _formPaintableFactory 0 3 #f _backgroundBasicColor _foregroundBasicColor)
    (let ()
      (let/ec jreturn
        (void))))
(define (PreGameScrollSelectionForm.jnew_5 _title _items _formPaintableFactory _backgroundBasicColor _foregroundBasicColor)
  (JR.clinitChain ScrollCurrentSelectionForm%)
  (define this (new PreGameScrollSelectionForm% [jclass "PreGameScrollSelectionForm"]))
  (PreGameScrollSelectionForm.jinit_5 this _title _items _formPaintableFactory _backgroundBasicColor _foregroundBasicColor)
  this)



