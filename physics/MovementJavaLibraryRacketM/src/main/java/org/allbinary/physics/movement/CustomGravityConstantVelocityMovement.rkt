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
;; package org.allbinary.physics.movement

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./BasicConstantVelocityMovement.rkt")
(lazy-require ["../../../../org/allbinary/game/physics/acceleration/GravityUtil.rkt" (GravityUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/physics/velocity/VelocityProperties.rkt" (VelocityProperties.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "./BasicConstantVelocityMovement.rkt"))

(define CustomGravityConstantVelocityMovement%
  (class BasicConstantVelocityMovement%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.physics.movement.CustomGravityConstantVelocityMovement")
    (field [f_customGravity 0])
    (field [f_gravityUtil JR.null])
    (define/override (jm_process_1 _layer)
    (let ([_velocityProperties JR.null])
      (let/ec jreturn
        (super jm_process_1 _layer)
        (JR.send (JR.get-field f_gravityUtil this) jm_process_2 (JR.send this jm_getVelocityProperties_0) (JR.get-field f_customGravity this))
        (set! _velocityProperties (JR.send this jm_getVelocityProperties_0))
        (JR.send _velocityProperties jm_limitMaxYForwardVelocity_0))))))
(define (CustomGravityConstantVelocityMovement.jclassValue) CustomGravityConstantVelocityMovement%)
(JR.registerType "CustomGravityConstantVelocityMovement" CustomGravityConstantVelocityMovement%)

(JR.registerClass! CustomGravityConstantVelocityMovement% BasicConstantVelocityMovement% #f)

(define (CustomGravityConstantVelocityMovement.jinit_2 this _speedBasicDecimal _customGravity)
  (BasicConstantVelocityMovement.jinit_2 this _speedBasicDecimal (VelocityProperties.jnew_2 (JR.castIntegral 'INT (JR.send _speedBasicDecimal jm_getUnscaled_0)) (JR.castIntegral 'INT (JR.send _speedBasicDecimal jm_getUnscaled_0))))
    
    (set-field! f_gravityUtil this (GravityUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_customGravity this _customGravity))))
(define (CustomGravityConstantVelocityMovement.jnew_2 _speedBasicDecimal _customGravity)
  (JR.clinitChain BasicConstantVelocityMovement%)
  (define this (new CustomGravityConstantVelocityMovement% [jclass "CustomGravityConstantVelocityMovement"]))
  (CustomGravityConstantVelocityMovement.jinit_2 this _speedBasicDecimal _customGravity)
  this)



