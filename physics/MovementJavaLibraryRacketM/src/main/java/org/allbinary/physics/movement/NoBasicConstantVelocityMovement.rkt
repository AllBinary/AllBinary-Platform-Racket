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
(lazy-require ["../../../../org/allbinary/game/physics/velocity/BasicVelocityProperties.rkt" (BasicVelocityProperties.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/math/BasicDecimal.rkt" (BasicDecimal.jstatic_ZERO_BIGDECIMAL)])
(provide (all-defined-out))
(provide (all-from-out "./BasicConstantVelocityMovement.rkt"))

(define NoBasicConstantVelocityMovement%
  (class BasicConstantVelocityMovement%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.physics.movement.NoBasicConstantVelocityMovement")
    (define/override (jm_process_1 _layer)
    (let ()
      (let/ec jreturn (void))))))
(define (NoBasicConstantVelocityMovement.jclassValue) NoBasicConstantVelocityMovement%)
(JR.registerType "NoBasicConstantVelocityMovement" NoBasicConstantVelocityMovement%)

(JR.registerClass! NoBasicConstantVelocityMovement% BasicConstantVelocityMovement% #f)

(define (NoBasicConstantVelocityMovement.jinit_0 this)
  (BasicConstantVelocityMovement.jinit_2 this (BasicDecimal.jstatic_ZERO_BIGDECIMAL) (BasicVelocityProperties.jnew_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (NoBasicConstantVelocityMovement.jnew_0)
  (JR.clinitChain BasicConstantVelocityMovement%)
  (define this (new NoBasicConstantVelocityMovement% [jclass "NoBasicConstantVelocityMovement"]))
  (NoBasicConstantVelocityMovement.jinit_0 this)
  this)



