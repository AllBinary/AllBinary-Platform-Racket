#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/animation/transition/shake/NoShakeAnimationListener.rkt" (NoShakeAnimationListener.jstatic_NO_SHAKE_ANIMATION_LISTENER)])
(lazy-require ["../../../../org/allbinary/animation/transition/shake/ShakeAnimationListenerFactory.rkt" (ShakeAnimationListenerFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/GameConfigurationCentral.rkt" (GameConfigurationCentral.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/AllBinaryNoVibration.rkt" (AllBinaryNoVibration.jstatic_NO_VIBRATION)])
(lazy-require ["../../../../org/allbinary/media/AllBinaryVibration.rkt" (AllBinaryVibration.jm_getInstance_0)])
(lazy-require ["./WaypointBehaviorBase.rkt" (WaypointBehaviorBase.jnew_0)])
(provide (all-defined-out))

(define AdvancedRTSProperties%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.AdvancedRTSProperties")
    (field [f_shakeListener JR.null])
    (field [f_vibration JR.null])
    (field [f_duration 0])
    (field [f_waypointBehaviorBase JR.null])))
(define (AdvancedRTSProperties.jclassValue) AdvancedRTSProperties%)
(JR.registerType "AdvancedRTSProperties" AdvancedRTSProperties%)

(define (AdvancedRTSProperties.jinit_4 this _shakeListener _vibration _duration _waypointBehaviorBase)
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_shakeListener this _shakeListener)
        (JR.set-field! f_vibration this _vibration)
        (JR.set-field! f_duration this _duration)
        (JR.set-field! f_waypointBehaviorBase this _waypointBehaviorBase))))
(define (AdvancedRTSProperties.jnew_4 _shakeListener _vibration _duration _waypointBehaviorBase)
  (define this (new AdvancedRTSProperties% [jclass "AdvancedRTSProperties"]))
  (AdvancedRTSProperties.jinit_4 this _shakeListener _vibration _duration _waypointBehaviorBase)
  this)

(define (AdvancedRTSProperties.jm_createPropertiesSimulated_0)
    (let ()
      (let/ec jreturn
        (jreturn (AdvancedRTSProperties.jnew_4 (NoShakeAnimationListener.jstatic_NO_SHAKE_ANIMATION_LISTENER) (AllBinaryNoVibration.jstatic_NO_VIBRATION) 0 (WaypointBehaviorBase.jnew_0))))))

(define (AdvancedRTSProperties.jm_createProperties_0)
    (let ()
      (let/ec jreturn
        (jreturn (AdvancedRTSProperties.jnew_4 (ShakeAnimationListenerFactory.jm_getInstance_0) (AllBinaryVibration.jm_getInstance_0) (JR.i32 (* (JR.valueCall (JR.send (JR.get-field f_VIBRATION (GameConfigurationCentral.jm_getInstance_0)) jm_getValue_0) 'jm_intValue_0) 100)) (WaypointBehaviorBase.jnew_0))))))



