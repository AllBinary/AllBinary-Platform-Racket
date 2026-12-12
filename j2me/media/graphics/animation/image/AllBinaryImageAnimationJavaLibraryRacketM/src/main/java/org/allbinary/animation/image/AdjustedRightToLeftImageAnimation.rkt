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
  "./RightToLeftImageAnimation.rkt")
(provide (all-defined-out))
(provide (all-from-out "./RightToLeftImageAnimation.rkt"))

(define AdjustedRightToLeftImageAnimation%
  (class RightToLeftImageAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.AdjustedRightToLeftImageAnimation")
    (field [f_dx 0])
    (field [f_dy 0])
    (define/public (jm_init_2 _dx _dy)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_dx this _dx)
        (JR.set-field! f_dy this _dy))))
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ()
      (let/ec jreturn
        (super jm_paintXY_3 _graphics (JR.i32 (+ _x (JR.get-field f_dx this))) (JR.i32 (+ _y (JR.get-field f_dy this)))))))))
(define (AdjustedRightToLeftImageAnimation.jclassValue) AdjustedRightToLeftImageAnimation%)
(JR.registerType "AdjustedRightToLeftImageAnimation" AdjustedRightToLeftImageAnimation%)

(JR.registerClass! AdjustedRightToLeftImageAnimation% RightToLeftImageAnimation% #f)

(define (AdjustedRightToLeftImageAnimation.jinit_4 this _image _dx _dy _animationBehavior)
  (RightToLeftImageAnimation.jinit_2 this _image _animationBehavior)
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_init_2 _dx _dy))))
(define (AdjustedRightToLeftImageAnimation.jnew_4 _image _dx _dy _animationBehavior)
  (JR.clinitChain RightToLeftImageAnimation%)
  (define this (new AdjustedRightToLeftImageAnimation% [jclass "AdjustedRightToLeftImageAnimation"]))
  (AdjustedRightToLeftImageAnimation.jinit_4 this _image _dx _dy _animationBehavior)
  this)



