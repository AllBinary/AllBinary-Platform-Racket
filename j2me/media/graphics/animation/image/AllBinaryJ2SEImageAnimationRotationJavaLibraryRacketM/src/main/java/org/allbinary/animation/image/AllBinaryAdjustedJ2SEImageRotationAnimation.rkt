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
;; package org.allbinary.animation.image

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./AllBinaryJ2SEImageRotationAnimation.rkt")
(provide (all-defined-out))
(provide (all-from-out "./AllBinaryJ2SEImageRotationAnimation.rkt"))

(define AllBinaryAdjustedJ2SEImageRotationAnimation%
  (class AllBinaryJ2SEImageRotationAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.AllBinaryAdjustedJ2SEImageRotationAnimation")
    (field [f_dx 0])
    (field [f_dy 0])
    (define/public (jm_init_2 _dx _dy)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_dx this _dx)
        (JR.set-field! f_dy this _dy))))
    (define/override (jm_setDx_1 _dx)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_dx this _dx))))
    (define/override (jm_getDx_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_dx this)))))
    (define/override (jm_setDy_1 _dy)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_dy this _dy))))
    (define/override (jm_getDy_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_dy this)))))
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ()
      (let/ec jreturn
        (super jm_paintXY_3 _graphics (JR.i32 (+ _x (JR.get-field f_dx this))) (JR.i32 (+ _y (JR.get-field f_dy this)))))))))
(define (AllBinaryAdjustedJ2SEImageRotationAnimation.jclassValue) AllBinaryAdjustedJ2SEImageRotationAnimation%)
(JR.registerType "AllBinaryAdjustedJ2SEImageRotationAnimation" AllBinaryAdjustedJ2SEImageRotationAnimation%)

(JR.registerClass! AllBinaryAdjustedJ2SEImageRotationAnimation% AllBinaryJ2SEImageRotationAnimation% #f)

(define (AllBinaryAdjustedJ2SEImageRotationAnimation.jinit_7 this _originalImage _image _angleInfo _totalAngle _dx _dy _animationBehavior)
  (AllBinaryJ2SEImageRotationAnimation.jinit_5 this _originalImage _image _angleInfo _totalAngle _animationBehavior)
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_init_2 _dx _dy))))
(define (AllBinaryAdjustedJ2SEImageRotationAnimation.jnew_7 _originalImage _image _angleInfo _totalAngle _dx _dy _animationBehavior)
  (JR.clinitChain AllBinaryJ2SEImageRotationAnimation%)
  (define this (new AllBinaryAdjustedJ2SEImageRotationAnimation% [jclass "AllBinaryAdjustedJ2SEImageRotationAnimation"]))
  (AllBinaryAdjustedJ2SEImageRotationAnimation.jinit_7 this _originalImage _image _angleInfo _totalAngle _dx _dy _animationBehavior)
  this)



