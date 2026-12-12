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
  "./ImageArrayAnimation.rkt")
(provide (all-defined-out))
(provide (all-from-out "./ImageArrayAnimation.rkt"))

(define AdjustedImageArrayAnimation%
  (class ImageArrayAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.AdjustedImageArrayAnimation")
    (field [f_dx 0])
    (field [f_dy 0])
    (define/public (jm_init_2 _dx _dy)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setDx_1 _dx)
        (JR.send this jm_setDy_1 _dy))))
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ()
      (let/ec jreturn
        (super jm_paintXY_3 _graphics (JR.i32 (+ _x (JR.get-field f_dx this))) (JR.i32 (+ _y (JR.get-field f_dy this)))))))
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
        (jreturn (JR.get-field f_dy this)))))))
(define (AdjustedImageArrayAnimation.jclassValue) AdjustedImageArrayAnimation%)
(JR.registerType "AdjustedImageArrayAnimation" AdjustedImageArrayAnimation%)

(JR.registerClass! AdjustedImageArrayAnimation% ImageArrayAnimation% #f)

(define (AdjustedImageArrayAnimation.jinit_4 this _imageArray _dx _dy _animationBehavior)
  (ImageArrayAnimation.jinit_2 this _imageArray _animationBehavior)
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_init_2 _dx _dy))))
(define (AdjustedImageArrayAnimation.jnew_4 _imageArray _dx _dy _animationBehavior)
  (JR.clinitChain ImageArrayAnimation%)
  (define this (new AdjustedImageArrayAnimation% [jclass "AdjustedImageArrayAnimation"]))
  (AdjustedImageArrayAnimation.jinit_4 this _imageArray _dx _dy _animationBehavior)
  this)



