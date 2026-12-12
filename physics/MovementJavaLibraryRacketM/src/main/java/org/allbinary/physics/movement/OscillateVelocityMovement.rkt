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
(lazy-require ["../../../../org/allbinary/game/physics/velocity/VelocityProperties.rkt" (VelocityProperties.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "./BasicConstantVelocityMovement.rkt"))

(define OscillateVelocityMovement%
  (class BasicConstantVelocityMovement%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.physics.movement.OscillateVelocityMovement")
    (field [f_oscillateMin 0])
    (field [f_oscillateMax 0])
    (field [f_oscillate 0])
    (field [f_oscillatePositive #f])
    (define/override (jm_process_1 _layer)
    (let ()
      (let/ec jreturn
        (super jm_process_1 _layer)
        (if (< (JR.get-field f_oscillate this) (JR.get-field f_oscillateMin this))
            (begin
            (JR.set-field! f_oscillatePositive this #t))
            (when (> (JR.get-field f_oscillate this) (JR.get-field f_oscillateMax this))
            (begin
            (JR.set-field! f_oscillatePositive this #f))))
        (if (JR.get-field f_oscillatePositive this)
            (begin
            (JR.set-field! f_oscillate this (JR.i32 (+ (JR.get-field f_oscillate this) 1)))
            (JR.send (JR.send (JR.send this jm_getVelocityProperties_0) jm_getVelocityXBasicDecimalP_0) jm_addint_1 2000))
            (begin
            (JR.set-field! f_oscillate this (JR.i32 (- (JR.get-field f_oscillate this) 1)))
            (JR.send (JR.send (JR.send this jm_getVelocityProperties_0) jm_getVelocityXBasicDecimalP_0) jm_subtractint_1 2000))))))))
(define (OscillateVelocityMovement.jclassValue) OscillateVelocityMovement%)
(JR.registerType "OscillateVelocityMovement" OscillateVelocityMovement%)

(JR.registerClass! OscillateVelocityMovement% BasicConstantVelocityMovement% #f)

(define (OscillateVelocityMovement.jinit_3 this _speedBasicDecimal _oscillateMin _oscillateMax)
  (BasicConstantVelocityMovement.jinit_2 this _speedBasicDecimal (VelocityProperties.jnew_2 (JR.castIntegral 'INT (JR.send _speedBasicDecimal jm_getUnscaled_0)) (JR.castIntegral 'INT (JR.send _speedBasicDecimal jm_getUnscaled_0))))
    
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_oscillateMin this _oscillateMin)
        (JR.set-field! f_oscillateMax this _oscillateMax))))
(define (OscillateVelocityMovement.jnew_3 _speedBasicDecimal _oscillateMin _oscillateMax)
  (JR.clinitChain BasicConstantVelocityMovement%)
  (define this (new OscillateVelocityMovement% [jclass "OscillateVelocityMovement"]))
  (OscillateVelocityMovement.jinit_3 this _speedBasicDecimal _oscillateMin _oscillateMax)
  this)



