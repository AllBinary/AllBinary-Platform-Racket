#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.physics.movement

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./BasicConstantVelocityMovement.rkt")
(lazy-require ["../../../../org/allbinary/logic/math/MathUtil.rkt" (MathUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/math/ScaleFactorFactory.rkt" (ScaleFactorFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./BasicConstantVelocityMovement.rkt"))

(define PreciseConstantVelocityMovement%
  (class BasicConstantVelocityMovement%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.physics.movement.PreciseConstantVelocityMovement")
    (field [f_accumulatedX 0])
    (field [f_accumulatedY 0])
    (field [f_accumulatedZ 0])
    (field [f_factorValue 0])
    (define/override (jm_init_3 _speedBasicDecimal _angle _otherAngle)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_process_1 _layer)
    (let ([_mathUtil JR.null][_velocityProperties JR.null])
      (let/ec jreturn
        (set! _mathUtil (MathUtil.jm_getInstance_0))
        (set! _velocityProperties (JR.send this jm_getVelocityProperties_0))
        (JR.set-field! f_accumulatedX this (JR.castIntegral 'INT (JR.i64 (+ (JR.get-field f_accumulatedX this) (JR.send (JR.send _velocityProperties jm_getVelocityXBasicDecimalP_0) jm_getUnscaled_0)))))
        (JR.set-field! f_accumulatedY this (JR.castIntegral 'INT (JR.i64 (+ (JR.get-field f_accumulatedY this) (JR.send (JR.send _velocityProperties jm_getVelocityYBasicDecimalP_0) jm_getUnscaled_0)))))
        (JR.set-field! f_accumulatedZ this (JR.castIntegral 'INT (JR.i64 (+ (JR.get-field f_accumulatedZ this) (JR.send (JR.send _velocityProperties jm_getVelocityZBasicDecimalP_0) jm_getUnscaled_0)))))
        (JR.send _layer jm_moveDXYZ_3 (JR.idiv (JR.get-field f_accumulatedX this) (JR.get-field f_factorValue this)) (JR.idiv (JR.get-field f_accumulatedY this) (JR.get-field f_factorValue this)) (JR.idiv (JR.get-field f_accumulatedZ this) (JR.get-field f_factorValue this)))
        (when (> (JR.send _mathUtil jm_abs_1 (JR.get-field f_accumulatedX this)) (JR.get-field f_factorValue this))
            (begin
            (JR.set-field! f_accumulatedX this 0)))
        (when (> (JR.send _mathUtil jm_abs_1 (JR.get-field f_accumulatedY this)) (JR.get-field f_factorValue this))
            (begin
            (JR.set-field! f_accumulatedY this 0)))
        (when (> (JR.send _mathUtil jm_abs_1 (JR.get-field f_accumulatedZ this)) (JR.get-field f_factorValue this))
            (begin
            (JR.set-field! f_accumulatedZ this 0))))))))
(define (PreciseConstantVelocityMovement.jclassValue) PreciseConstantVelocityMovement%)
(JR.registerType "PreciseConstantVelocityMovement" PreciseConstantVelocityMovement%)

(JR.registerClass! PreciseConstantVelocityMovement% BasicConstantVelocityMovement% #f)

(define (PreciseConstantVelocityMovement.jinit_2 this _basicDecimal _velocityProperties)
  (BasicConstantVelocityMovement.jinit_2 this _basicDecimal _velocityProperties)
    
    
    
    (set-field! f_factorValue this (JR.get-field f_DEFAULT_SCALE_VALUE (ScaleFactorFactory.jm_getInstance_0)))
    (let ()
      (let/ec jreturn
        (void))))
(define (PreciseConstantVelocityMovement.jnew_2 _basicDecimal _velocityProperties)
  (JR.clinitChain BasicConstantVelocityMovement%)
  (define this (new PreciseConstantVelocityMovement% [jclass "PreciseConstantVelocityMovement"]))
  (PreciseConstantVelocityMovement.jinit_2 this _basicDecimal _velocityProperties)
  this)



