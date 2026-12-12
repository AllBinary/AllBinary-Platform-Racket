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

(define SimpleGravityVelocityMovement%
  (class BasicConstantVelocityMovement%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.physics.movement.SimpleGravityVelocityMovement")
    (field [f_gravityUtil JR.null])
    (define/override (jm_process_1 _layer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gravityUtil this) jm_process_2 (JR.send this jm_getVelocityProperties_0) (JR.get-field f_GAME_GRAVITY_VELOCITY (JR.get-field f_gravityUtil this)))
        (super jm_process_1 _layer))))))
(define (SimpleGravityVelocityMovement.jclassValue) SimpleGravityVelocityMovement%)
(JR.registerType "SimpleGravityVelocityMovement" SimpleGravityVelocityMovement%)

(JR.registerClass! SimpleGravityVelocityMovement% BasicConstantVelocityMovement% #f)

(define (SimpleGravityVelocityMovement.jinit_1 this _speedBasicDecimal)
  (BasicConstantVelocityMovement.jinit_2 this _speedBasicDecimal (VelocityProperties.jnew_2 (JR.castIntegral 'INT (JR.send _speedBasicDecimal jm_getUnscaled_0)) (JR.castIntegral 'INT (JR.send _speedBasicDecimal jm_getUnscaled_0))))
    (set-field! f_gravityUtil this (GravityUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (SimpleGravityVelocityMovement.jnew_1 _speedBasicDecimal)
  (JR.clinitChain BasicConstantVelocityMovement%)
  (define this (new SimpleGravityVelocityMovement% [jclass "SimpleGravityVelocityMovement"]))
  (SimpleGravityVelocityMovement.jinit_1 this _speedBasicDecimal)
  this)



