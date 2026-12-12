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
  "./HackRotationSpriteIndexedAnimation.rkt")
(lazy-require ["../../../../../org/allbinary/math/AngleFactory.rkt" (AngleFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/math/AngleInfo.rkt" (AngleInfo.jm_getInstance_1)])
(provide (all-defined-out))
(provide (all-from-out "./HackRotationSpriteIndexedAnimation.rkt"))

(define AllBinarySpriteRotationAnimation%
  (class HackRotationSpriteIndexedAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.sprite.AllBinarySpriteRotationAnimation")
    (define/override (jm_nextRotation_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_sprite this) jm_nextFrame_0)
        (JR.send (JR.get-field f_angleInfo this) jm_adjustAngle_1 (JR.send (JR.get-field f_sprite this) jm_getFrame_0)))))
    (define/override (jm_previousRotation_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_sprite this) jm_prevFrame_0)
        (JR.send (JR.get-field f_angleInfo this) jm_adjustAngle_1 (JR.send (JR.get-field f_sprite this) jm_getFrame_0)))))
    (define/override (jm_setFrameByDirection_1 _direction)
    (let ([_angle JR.null])
      (let/ec jreturn
        (set! _angle (JR.send (JR.get-field f_directionUtil this) jm_getFrameAngle_1 _direction))
        (JR.send this jm_adjustFrameToAngle_1 _angle))))
    (define/override (jm_setFrameToAngle_1 _angle)
    (let ()
      (let/ec jreturn
        (JR.send this jm_adjustFrameToAngle_1 _angle))))
    (define/override (jm_setFrame_1 _index)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_sprite this) jm_setFrame_1 _index)
        (JR.send (JR.get-field f_angleInfo this) jm_adjustAngle_1 (JR.send this jm_getFrame_0)))))
    (define/override (jm_adjustFrameToAngle_1 _angle)
    (let ()
      (let/ec jreturn
        (JR.send this jm_adjustFrame_1 (JR.send _angle jm_getValue_0)))))
    (define/override (jm_adjustFrame_1 _angle)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setFrame_1 (JR.send (JR.get-field f_frameUtil this) jm_getFrameForAngle_2 _angle (JR.castIntegral 'INT (JR.send (JR.send (JR.get-field f_angleInfo this) jm_getAngleIncrementInfo_0) jm_getAngleIncrement_0)))))))))
(define (AllBinarySpriteRotationAnimation.jclassValue) AllBinarySpriteRotationAnimation%)
(JR.registerType "AllBinarySpriteRotationAnimation" AllBinarySpriteRotationAnimation%)

(JR.registerClass! AllBinarySpriteRotationAnimation% HackRotationSpriteIndexedAnimation% #f)

(define (AllBinarySpriteRotationAnimation.jinit_3 this _sprite _image _animationBehavior)
  (HackRotationSpriteIndexedAnimation.jinit_4 this _sprite _image (AngleInfo.jm_getInstance_1 (JR.castIntegral 'SHORT (JR.idiv (JR.get-field f_TOTAL_ANGLE (AngleFactory.jm_getInstance_0)) (JR.send _sprite jm_getRawFrameCount_0)))) _animationBehavior)
    (let ()
      (let/ec jreturn
        (void)
        (JR.send (JR.get-field f_angleInfo this) jm_adjustAngle_1 (JR.send (JR.get-field f_sprite this) jm_getFrame_0)))))
(define (AllBinarySpriteRotationAnimation.jnew_3 _sprite _image _animationBehavior)
  (JR.clinitChain HackRotationSpriteIndexedAnimation%)
  (define this (new AllBinarySpriteRotationAnimation% [jclass "AllBinarySpriteRotationAnimation"]))
  (AllBinarySpriteRotationAnimation.jinit_3 this _sprite _image _animationBehavior)
  this)



