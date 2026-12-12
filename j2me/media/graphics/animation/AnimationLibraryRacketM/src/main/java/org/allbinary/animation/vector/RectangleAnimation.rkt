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

(define RectangleAnimation%
  (class Animation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.vector.RectangleAnimation")
    (field [f_width 0])
    (field [f_height 0])
    (define/override (jm_nextFrame_0)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_basicSetColorUtil this) jm_setBasicColorP3_3 _graphics (JR.send this jm_getBasicColorP_0) (JR.send this jm_getColor_0))
        (JR.send _graphics jm_drawRect_4 _x _y (JR.get-field f_width this) (JR.get-field f_height this)))))
    (define/public (jm_setWidth_1 _width)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_width this _width))))
    (define/public (jm_setHeight_1 _height)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_height this _height))))
    (define/override (jm_getBasicColorP_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getBasicColorP_0)))))
    (define/override (jm_setBasicColorP_1 _basicColor)
    (let ()
      (let/ec jreturn
        (super jm_setBasicColorP_1 _basicColor))))))
(define (RectangleAnimation.jclassValue) RectangleAnimation%)
(JR.registerType "RectangleAnimation" RectangleAnimation%)

(JR.registerClass! RectangleAnimation% Animation% #f)

(define (RectangleAnimation.jinit_3 this _width _height _basicColor)
  (Animation.jinit_0 this)
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_width this _width)
        (JR.set-field! f_height this _height)
        (JR.send this jm_setBasicColorP_1 _basicColor))))
(define (RectangleAnimation.jnew_3 _width _height _basicColor)
  (JR.clinitChain Animation%)
  (define this (new RectangleAnimation% [jclass "RectangleAnimation"]))
  (RectangleAnimation.jinit_3 this _width _height _basicColor)
  this)



