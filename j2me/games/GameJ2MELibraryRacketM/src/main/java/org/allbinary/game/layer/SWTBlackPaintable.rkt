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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/graphics/paint/Paintable.rkt")
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorSetUtil.rkt" (BasicColorSetUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/graphics/paint/Paintable.rkt"))

(define SWTBlackPaintable%
  (class Paintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.SWTBlackPaintable")
    (field [f_basicSetColorUtil JR.null])
    (field [f_BLACK JR.null])
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_basicSetColorUtil this) jm_setBasicColorP_2 _graphics (JR.get-field f_BLACK this)))))))
(define (SWTBlackPaintable.jclassValue) SWTBlackPaintable%)
(JR.registerType "SWTBlackPaintable" SWTBlackPaintable%)

(JR.registerClass! SWTBlackPaintable% Paintable% #f)

(define (SWTBlackPaintable.jinit_0 this)
  (Paintable.jinit_0 this)
    (set-field! f_basicSetColorUtil this (BasicColorSetUtil.jm_getInstance_0))
    (set-field! f_BLACK this (JR.get-field f_BLACK (BasicColorFactory.jm_getInstance_0)))
  (void))
(define (SWTBlackPaintable.jnew_0)
  (JR.clinitChain Paintable%)
  (define this (new SWTBlackPaintable% [jclass "SWTBlackPaintable"]))
  (SWTBlackPaintable.jinit_0 this)
  this)



