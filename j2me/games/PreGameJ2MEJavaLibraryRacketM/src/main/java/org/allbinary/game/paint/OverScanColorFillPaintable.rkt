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
;; package org.allbinary.game.paint

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./ColorFillPaintable.rkt")
(provide (all-defined-out))
(provide (all-from-out "./ColorFillPaintable.rkt"))

(define OverScanColorFillPaintable%
  (class ColorFillPaintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.paint.OverScanColorFillPaintable")
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send _graphics jm_setColor_1 (JR.get-field f_colorP this))
        (JR.send _graphics jm_fillRect_4 (JR.i32 (- (JR.send _graphics jm_getClipX_0))) (JR.i32 (- (JR.send _graphics jm_getClipY_0))) (JR.i32 (+ (JR.send (JR.get-field f_displayInfoSingleton this) jm_getLastWidth_0) (JR.i32 (* (JR.send _graphics jm_getClipX_0) 2)))) (JR.i32 (+ (JR.send (JR.get-field f_displayInfoSingleton this) jm_getLastHeight_0) (JR.i32 (* (JR.send _graphics jm_getClipY_0) 2))))))))))
(define (OverScanColorFillPaintable.jclassValue) OverScanColorFillPaintable%)
(JR.registerType "OverScanColorFillPaintable" OverScanColorFillPaintable%)

(JR.registerClass! OverScanColorFillPaintable% ColorFillPaintable% #f)

(define (OverScanColorFillPaintable.jinit_1 this _basicColor)
  (ColorFillPaintable.jinit_1 this _basicColor)
    (let ()
      (let/ec jreturn
        (void))))
(define (OverScanColorFillPaintable.jnew_1 _basicColor)
  (JR.clinitChain ColorFillPaintable%)
  (define this (new OverScanColorFillPaintable% [jclass "OverScanColorFillPaintable"]))
  (OverScanColorFillPaintable.jinit_1 this _basicColor)
  this)



