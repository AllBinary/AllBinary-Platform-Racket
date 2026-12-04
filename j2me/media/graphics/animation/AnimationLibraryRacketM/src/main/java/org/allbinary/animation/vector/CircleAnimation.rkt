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
(lazy-require ["../../../../org/allbinary/math/AngleFactory.rkt" (AngleFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/Animation.rkt"))
(provide (all-from-out "../../../../org/allbinary/graphics/color/ColorCompositeInterface.rkt"))

(define CircleAnimation%
  (class Animation%
    (super-new)
    (field [f_TOTAL_ANGLE 0])
    (field [f_width 0])
    (field [f_height 0])
    (define/override (jm_nextFrame_0)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ()
      (let/ec jreturn
        (JR.className (get-field f_basicSetColorUtil this))
        (send _graphics jm_drawArc_6 _x _y (get-field f_width this) (get-field f_height this) 0 (get-field f_TOTAL_ANGLE this)))))
    (define/override (jm_getBasicColorP_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getBasicColorP_0)))))
    (define/override (jm_setBasicColorP_1 _basicColor)
    (let ()
      (let/ec jreturn
        (super jm_setBasicColorP_1 _basicColor))))))
(define (CircleAnimation.jclassValue) CircleAnimation%)

(JR.registerClass! CircleAnimation% Animation% #f)

(define (CircleAnimation.jinit_3 this _width _height _basicColor)
  (Animation.jinit_0 this)
    (set-field! f_TOTAL_ANGLE this (get-field f_TOTAL_ANGLE (AngleFactory.jm_getInstance_0)))
    
    
    (let ()
      (let/ec jreturn
        (set-field! f_width this _width)
        (set-field! f_height this _height)
        (send this jm_setBasicColorP_1 _basicColor))))
(define (CircleAnimation.jnew_3 _width _height _basicColor)
  (JR.clinitChain Animation%)
  (define this (new CircleAnimation% [jclass "CircleAnimation"]))
  (CircleAnimation.jinit_3 this _width _height _basicColor)
  this)



