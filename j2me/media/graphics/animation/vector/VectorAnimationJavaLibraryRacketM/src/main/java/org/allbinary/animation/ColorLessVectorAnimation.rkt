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
;; package org.allbinary.animation

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "./VectorAnimation.rkt")
(lazy-require ["../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./VectorAnimation.rkt"))

(define ColorLessVectorAnimation%
  (class VectorAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.ColorLessVectorAnimation")
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ()
      (let/ec jreturn
        (JR.send this jm_paintVectors_3 _graphics _x _y))))))
(define (ColorLessVectorAnimation.jclassValue) ColorLessVectorAnimation%)
(JR.registerType "ColorLessVectorAnimation" ColorLessVectorAnimation%)

(JR.registerClass! ColorLessVectorAnimation% VectorAnimation% #f)

(define (ColorLessVectorAnimation.jinit_2 this _currentPoints _animationBehavior)
  (VectorAnimation.jinit_3 this _currentPoints (JR.get-field f_WHITE (BasicColorFactory.jm_getInstance_0)) _animationBehavior)
    (let ()
      (let/ec jreturn
        (void))))
(define (ColorLessVectorAnimation.jnew_2 _currentPoints _animationBehavior)
  (JR.clinitChain VectorAnimation%)
  (define this (new ColorLessVectorAnimation% [jclass "ColorLessVectorAnimation"]))
  (ColorLessVectorAnimation.jinit_2 this _currentPoints _animationBehavior)
  this)



