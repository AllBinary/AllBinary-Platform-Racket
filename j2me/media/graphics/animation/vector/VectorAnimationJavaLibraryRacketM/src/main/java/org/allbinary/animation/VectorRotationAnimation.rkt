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
  "./VectorBaseRotationAnimation.rkt")
(lazy-require ["../../../org/allbinary/math/AngleFactory.rkt" (AngleFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/math/AngleInfo.rkt" (AngleInfo.jm_getInstance_1)])
(provide (all-defined-out))
(provide (all-from-out "./VectorBaseRotationAnimation.rkt"))

(define VectorRotationAnimation%
  (class VectorBaseRotationAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.VectorRotationAnimation")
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
        (super jm_setFrame_1 _index)
        (JR.send (JR.get-field f_angleInfo this) jm_adjustAngle_1 (JR.send this jm_getFrame_0)))))
    (define/override (jm_adjustFrame_1 _newAngle)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setFrame_1 (JR.send (JR.get-field f_frameUtil this) jm_getFrameForAngle_2 _newAngle (JR.castIntegral 'INT (JR.send (JR.send (JR.get-field f_angleInfo this) jm_getAngleIncrementInfo_0) jm_getAngleIncrement_0)))))))
    (define/override (jm_adjustFrameToAngle_1 _newAngle)
    (let ()
      (let/ec jreturn
        (JR.send this jm_adjustFrame_1 (JR.send _newAngle jm_getValue_0)))))))
(define (VectorRotationAnimation.jclassValue) VectorRotationAnimation%)
(JR.registerType "VectorRotationAnimation" VectorRotationAnimation%)

(JR.registerClass! VectorRotationAnimation% VectorBaseRotationAnimation% #f)

(define (VectorRotationAnimation.jinit_3 this _currentPoints _basicColor _animationBehavior)
  (VectorBaseRotationAnimation.jinit_4 this (AngleInfo.jm_getInstance_1 (JR.castIntegral 'SHORT (JR.idiv (JR.get-field f_TOTAL_ANGLE (AngleFactory.jm_getInstance_0)) (JR.length _currentPoints)))) _currentPoints _basicColor _animationBehavior)
    (let ()
      (let/ec jreturn
        (void)
        (JR.send (JR.get-field f_angleInfo this) jm_adjustAngle_1 (JR.send this jm_getFrame_0)))))
(define (VectorRotationAnimation.jnew_3 _currentPoints _basicColor _animationBehavior)
  (JR.clinitChain VectorBaseRotationAnimation%)
  (define this (new VectorRotationAnimation% [jclass "VectorRotationAnimation"]))
  (VectorRotationAnimation.jinit_3 this _currentPoints _basicColor _animationBehavior)
  this)



