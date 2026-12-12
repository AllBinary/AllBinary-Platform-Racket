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
  "./LeftToRightImageAnimation.rkt")
(provide (all-defined-out))
(provide (all-from-out "./LeftToRightImageAnimation.rkt"))

(define AdjustedLeftToRightImageAnimation%
  (class LeftToRightImageAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.AdjustedLeftToRightImageAnimation")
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
(define (AdjustedLeftToRightImageAnimation.jclassValue) AdjustedLeftToRightImageAnimation%)
(JR.registerType "AdjustedLeftToRightImageAnimation" AdjustedLeftToRightImageAnimation%)

(JR.registerClass! AdjustedLeftToRightImageAnimation% LeftToRightImageAnimation% #f)

(define (AdjustedLeftToRightImageAnimation.jinit_5 this _image _sequenceArray _dx _dy _animationBehavior)
  (LeftToRightImageAnimation.jinit_3 this _image _sequenceArray _animationBehavior)
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_init_2 _dx _dy))))
(define (AdjustedLeftToRightImageAnimation.jnew_5 _image _sequenceArray _dx _dy _animationBehavior)
  (JR.clinitChain LeftToRightImageAnimation%)
  (define this (new AdjustedLeftToRightImageAnimation% [jclass "AdjustedLeftToRightImageAnimation"]))
  (AdjustedLeftToRightImageAnimation.jinit_5 this _image _sequenceArray _dx _dy _animationBehavior)
  this)



