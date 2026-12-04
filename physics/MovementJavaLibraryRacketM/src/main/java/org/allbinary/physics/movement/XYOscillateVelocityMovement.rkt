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

(define XYOscillateVelocityMovement%
  (class BasicConstantVelocityMovement%
    (super-new)
    (field [f_oscillateMin 0])
    (field [f_oscillateMax 0])
    (field [f_oscillate 0])
    (field [f_oscillatePositive #f])
    (define/override (jm_process_1 _layer)
    (let ()
      (let/ec jreturn
        (super jm_process_1 _layer)
        (if (< (get-field f_oscillate this) (get-field f_oscillateMin this))
            (begin
            (set-field! f_oscillatePositive this #t)
            (JR.className (JR.className (send this jm_getVelocityProperties_0))))
            (when (> (get-field f_oscillate this) (get-field f_oscillateMax this))
            (begin
            (set-field! f_oscillatePositive this #f)
            (JR.className (JR.className (send this jm_getVelocityProperties_0))))))
        (if (get-field f_oscillatePositive this)
            (begin
            (set-field! f_oscillate this (JR.i32 (+ (get-field f_oscillate this) 1)))
            (JR.className (JR.className (send this jm_getVelocityProperties_0))))
            (begin
            (set-field! f_oscillate this (JR.i32 (- (get-field f_oscillate this) 1)))
            (JR.className (JR.className (send this jm_getVelocityProperties_0))))))))))
(define (XYOscillateVelocityMovement.jclassValue) XYOscillateVelocityMovement%)

(JR.registerClass! XYOscillateVelocityMovement% BasicConstantVelocityMovement% #f)

(define (XYOscillateVelocityMovement.jinit_3 this _speedBasicDecimal _oscillateMin _oscillateMax)
  (BasicConstantVelocityMovement.jinit_2 this _speedBasicDecimal (VelocityProperties.jnew_2 (JR.i32 (send _speedBasicDecimal jm_getUnscaled_0)) (JR.i32 (send _speedBasicDecimal jm_getUnscaled_0))))
    
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (set-field! f_oscillateMin this _oscillateMin)
        (set-field! f_oscillateMax this _oscillateMax))))
(define (XYOscillateVelocityMovement.jnew_3 _speedBasicDecimal _oscillateMin _oscillateMax)
  (JR.clinitChain BasicConstantVelocityMovement%)
  (define this (new XYOscillateVelocityMovement% [jclass "XYOscillateVelocityMovement"]))
  (XYOscillateVelocityMovement.jinit_3 this _speedBasicDecimal _oscillateMin _oscillateMax)
  this)



