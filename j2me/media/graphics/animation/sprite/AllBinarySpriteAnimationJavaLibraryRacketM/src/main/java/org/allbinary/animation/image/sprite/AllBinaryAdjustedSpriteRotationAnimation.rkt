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
;; package org.allbinary.animation.image.sprite

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./AllBinarySpriteRotationAnimation.rkt")
(provide (all-defined-out))
(provide (all-from-out "./AllBinarySpriteRotationAnimation.rkt"))

(define AllBinaryAdjustedSpriteRotationAnimation%
  (class AllBinarySpriteRotationAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.sprite.AllBinaryAdjustedSpriteRotationAnimation")
    (field [f_dx 0])
    (field [f_dy 0])
    (define/override (jm_paintXY_3 _g _x _y)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_sprite this) jm_setPosition_2 (JR.i32 (+ _x (JR.get-field f_dx this))) (JR.i32 (+ _y (JR.get-field f_dy this))))
        (JR.send this jm_paint_1 _g))))))
(define (AllBinaryAdjustedSpriteRotationAnimation.jclassValue) AllBinaryAdjustedSpriteRotationAnimation%)
(JR.registerType "AllBinaryAdjustedSpriteRotationAnimation" AllBinaryAdjustedSpriteRotationAnimation%)

(JR.registerClass! AllBinaryAdjustedSpriteRotationAnimation% AllBinarySpriteRotationAnimation% #f)

(define (AllBinaryAdjustedSpriteRotationAnimation.jinit_5 this _sprite _image _dx _dy _animationBehavior)
  (AllBinarySpriteRotationAnimation.jinit_3 this _sprite _image _animationBehavior)
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_dx this _dx)
        (JR.set-field! f_dy this _dy))))
(define (AllBinaryAdjustedSpriteRotationAnimation.jnew_5 _sprite _image _dx _dy _animationBehavior)
  (JR.clinitChain AllBinarySpriteRotationAnimation%)
  (define this (new AllBinaryAdjustedSpriteRotationAnimation% [jclass "AllBinaryAdjustedSpriteRotationAnimation"]))
  (AllBinaryAdjustedSpriteRotationAnimation.jinit_5 this _sprite _image _dx _dy _animationBehavior)
  this)



