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
;; package org.allbinary.animation.vector

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/graphics/color/ColorCompositeInterface.rkt"
  "./RectangleFilledAnimation.rkt")
(provide (all-defined-out))
(provide (all-from-out "./RectangleFilledAnimation.rkt"))
(provide (all-from-out "../../../../org/allbinary/graphics/color/ColorCompositeInterface.rkt"))

(define RectangleFilledAdjustedAnimation%
  (class RectangleFilledAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.vector.RectangleFilledAdjustedAnimation")
    (field [f_offsetX 0])
    (field [f_offsetY 0])
    (define/override (jm_nextFrame_0)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_basicSetColorUtil this) jm_setBasicColorP3_3 _graphics (JR.send this jm_getBasicColorP_0) (JR.send this jm_getColor_0))
        (super jm_paintXY_3 _graphics (JR.i32 (+ _x (JR.get-field f_offsetX this))) (JR.i32 (+ _y (JR.get-field f_offsetY this)))))))
    (define/public (jm_setOffsetX_1 _offsetX)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_offsetX this _offsetX))))
    (define/public (jm_setOffsetY_1 _offsetY)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_offsetY this _offsetY))))
    (define/override (jm_getBasicColorP_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getBasicColorP_0)))))
    (define/override (jm_setBasicColorP_1 _basicColor)
    (let ()
      (let/ec jreturn
        (super jm_setBasicColorP_1 _basicColor))))))
(define (RectangleFilledAdjustedAnimation.jclassValue) RectangleFilledAdjustedAnimation%)
(JR.registerType "RectangleFilledAdjustedAnimation" RectangleFilledAdjustedAnimation%)

(JR.registerClass! RectangleFilledAdjustedAnimation% RectangleFilledAnimation% #f)

(define (RectangleFilledAdjustedAnimation.jinit_5 this _width _height _offsetX _offsetY _basicColor)
  (RectangleFilledAnimation.jinit_3 this _width _height _basicColor)
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_offsetX this _offsetX)
        (JR.set-field! f_offsetY this _offsetY)
        (JR.send this jm_setBasicColorP_1 _basicColor))))
(define (RectangleFilledAdjustedAnimation.jnew_5 _width _height _offsetX _offsetY _basicColor)
  (JR.clinitChain RectangleFilledAnimation%)
  (define this (new RectangleFilledAdjustedAnimation% [jclass "RectangleFilledAdjustedAnimation"]))
  (RectangleFilledAdjustedAnimation.jinit_5 this _width _height _offsetX _offsetY _basicColor)
  this)



