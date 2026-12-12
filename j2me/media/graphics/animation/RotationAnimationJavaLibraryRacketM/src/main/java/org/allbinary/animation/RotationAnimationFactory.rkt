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
  "./AnimationInterfaceFactoryInterface.rkt"
  "./ProceduralAnimationInterfaceFactoryInterface.rkt")
(lazy-require ["../../../org/allbinary/game/configuration/GameConfigurationCentral.rkt" (GameConfigurationCentral.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/math/AngleFactory.rkt" (AngleFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/math/AngleInfo.rkt" (AngleInfo.jm_getInstance_1)])
(lazy-require ["./NullRotationAnimation.rkt" (NullRotationAnimation.jm_createTotalAngle_3)])
(lazy-require ["./AnimationBehavior.rkt" (AnimationBehavior.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./AnimationInterfaceFactoryInterface.rkt"))
(provide (all-from-out "./ProceduralAnimationInterfaceFactoryInterface.rkt"))

(define RotationAnimationFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.RotationAnimationFactory")
    (field [f_totalAngle 0])
    (field [f_angleIncrement 0])
    (define/public (jm_getInstance_1 _instanceId)
    (let ()
      (let/ec jreturn
        (jreturn (NullRotationAnimation.jm_createTotalAngle_3 (AngleInfo.jm_getInstance_1 (JR.get-field f_angleIncrement this)) (JR.get-field f_totalAngle this) (AnimationBehavior.jm_getInstance_0))))))
    (define/public (jm_getInstanceAnimation_1 _animationInterface)
    (let ()
      (let/ec jreturn
        (jreturn (NullRotationAnimation.jm_createTotalAngle_3 (AngleInfo.jm_getInstance_1 (JR.get-field f_angleIncrement this)) (JR.get-field f_totalAngle this) (AnimationBehavior.jm_getInstance_0))))))
    (define/public (jm_setInitialScale_1 _scaleProperties)
    (let ()
      (let/ec jreturn (void))))))
(define (RotationAnimationFactory.jclassValue) RotationAnimationFactory%)
(JR.registerType "RotationAnimationFactory" RotationAnimationFactory%)

(define (RotationAnimationFactory.jinit_2 this _totalAngle _angleIncrement)
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_totalAngle this _totalAngle)
        (JR.set-field! f_angleIncrement this _angleIncrement))))
(define (RotationAnimationFactory.jnew_2 _totalAngle _angleIncrement)
  (define this (new RotationAnimationFactory% [jclass "RotationAnimationFactory"]))
  (RotationAnimationFactory.jinit_2 this _totalAngle _angleIncrement)
  this)

(define (RotationAnimationFactory.jm_createFactory_0)
    (let ([_totalAngle JR.null])
      (let/ec jreturn
        (set! _totalAngle (JR.get-field f_TOTAL_ANGLE (AngleFactory.jm_getInstance_0)))
        (jreturn (RotationAnimationFactory.jnew_2 _totalAngle (JR.castIntegral 'SHORT (JR.idiv _totalAngle (JR.send (GameConfigurationCentral.jm_getInstance_0) jm_getGameControlFidelity_0))))))))



