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
  "../../../../org/allbinary/animation/Animation.rkt"
  "../../../../org/allbinary/graphics/color/ColorCompositeInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/Animation.rkt"))
(provide (all-from-out "../../../../org/allbinary/graphics/color/ColorCompositeInterface.rkt"))

(define RectangleAdjustedAnimation%
  (class Animation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.vector.RectangleAdjustedAnimation")
    (field [f_width 0])
    (field [f_height 0])
    (field [f_offsetX 0])
    (field [f_offsetY 0])
    (define/override (jm_nextFrame_0)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_basicSetColorUtil this) jm_setBasicColorP3_3 _graphics (JR.send this jm_getBasicColorP_0) (JR.send this jm_getColor_0))
        (JR.send _graphics jm_drawRect_4 (JR.i32 (+ _x (JR.get-field f_offsetX this))) (JR.i32 (+ _y (JR.get-field f_offsetY this))) (JR.get-field f_width this) (JR.get-field f_height this)))))
    (define/public (jm_setWidth_1 _width)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_width this _width))))
    (define/public (jm_setHeight_1 _height)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_height this _height))))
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
(define (RectangleAdjustedAnimation.jclassValue) RectangleAdjustedAnimation%)
(JR.registerType "RectangleAdjustedAnimation" RectangleAdjustedAnimation%)

(JR.registerClass! RectangleAdjustedAnimation% Animation% #f)

(define (RectangleAdjustedAnimation.jinit_5 this _width _height _offsetX _offsetY _basicColor)
  (Animation.jinit_0 this)
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_width this _width)
        (JR.set-field! f_height this _height)
        (JR.set-field! f_offsetX this _offsetX)
        (JR.set-field! f_offsetY this _offsetY)
        (JR.send this jm_setBasicColorP_1 _basicColor))))
(define (RectangleAdjustedAnimation.jnew_5 _width _height _offsetX _offsetY _basicColor)
  (JR.clinitChain Animation%)
  (define this (new RectangleAdjustedAnimation% [jclass "RectangleAdjustedAnimation"]))
  (RectangleAdjustedAnimation.jinit_5 this _width _height _offsetX _offsetY _basicColor)
  this)



