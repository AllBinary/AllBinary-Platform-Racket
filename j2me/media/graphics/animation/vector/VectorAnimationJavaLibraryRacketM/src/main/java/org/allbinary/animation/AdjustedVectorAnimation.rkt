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
(provide (all-defined-out))
(provide (all-from-out "./VectorAnimation.rkt"))

(define AdjustedVectorAnimation%
  (class VectorAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.AdjustedVectorAnimation")
    (field [f_dx 0])
    (field [f_dy 0])
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ()
      (let/ec jreturn
        (super jm_paintXY_3 _graphics (JR.i32 (+ _x (JR.get-field f_dx this))) (JR.i32 (+ _y (JR.get-field f_dy this)))))))))
(define (AdjustedVectorAnimation.jclassValue) AdjustedVectorAnimation%)
(JR.registerType "AdjustedVectorAnimation" AdjustedVectorAnimation%)

(JR.registerClass! AdjustedVectorAnimation% VectorAnimation% #f)

(define (AdjustedVectorAnimation.jinit_5 this _currentPoints _basicColor _dx _dy _animationBehavior)
  (VectorAnimation.jinit_3 this _currentPoints _basicColor _animationBehavior)
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_dx this _dx)
        (JR.set-field! f_dy this _dy))))
(define (AdjustedVectorAnimation.jnew_5 _currentPoints _basicColor _dx _dy _animationBehavior)
  (JR.clinitChain VectorAnimation%)
  (define this (new AdjustedVectorAnimation% [jclass "AdjustedVectorAnimation"]))
  (AdjustedVectorAnimation.jinit_5 this _currentPoints _basicColor _dx _dy _animationBehavior)
  this)



