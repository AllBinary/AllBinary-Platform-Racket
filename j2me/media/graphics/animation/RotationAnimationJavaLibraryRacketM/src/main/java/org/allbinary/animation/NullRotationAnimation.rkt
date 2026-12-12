#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.animation

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "./RotationAnimation.rkt")
(lazy-require ["../../../org/allbinary/math/AngleFactory.rkt" (AngleFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/math/AngleInfo.rkt" (AngleInfo.jm_getInstance_1)])
(lazy-require ["../../../org/allbinary/util/CircularIndexUtil.rkt" (CircularIndexUtil.jm_createInstance_1)])
(provide (all-defined-out))
(provide (all-from-out "./RotationAnimation.rkt"))

(define NullRotationAnimation%
  (class RotationAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.NullRotationAnimation")
    (define/override (jm_getAnimationSize_0)
    (let ()
      (let/ec jreturn
        (jreturn 0))))))
(define (NullRotationAnimation.jclassValue) NullRotationAnimation%)
(JR.registerType "NullRotationAnimation" NullRotationAnimation%)

(JR.registerClass! NullRotationAnimation% RotationAnimation% #f)

(define (NullRotationAnimation.jinit_3 this _angleInfo _circularIndexUtil _animationBehavior)
  (RotationAnimation.jinit_3 this _angleInfo _circularIndexUtil _animationBehavior)
    (let ()
      (let/ec jreturn
        (void))))
(define (NullRotationAnimation.jnew_3 _angleInfo _circularIndexUtil _animationBehavior)
  (JR.clinitChain RotationAnimation%)
  (define this (new NullRotationAnimation% [jclass "NullRotationAnimation"]))
  (NullRotationAnimation.jinit_3 this _angleInfo _circularIndexUtil _animationBehavior)
  this)

(define (NullRotationAnimation.jm_createTotalAngle_3 _angleInfo _totalAngle _animationBehavior)
  (JR.clinitChain RotationAnimation%)
    (let ()
      (let/ec jreturn
        (jreturn (NullRotationAnimation.jnew_3 _angleInfo (CircularIndexUtil.jm_createInstance_1 (JR.idiv _totalAngle (JR.send (JR.send _angleInfo jm_getAngleIncrementInfo_0) jm_getAngleIncrement_0))) _animationBehavior)))))

(define (NullRotationAnimation.jm_createQuarter_1 _animationBehavior)
  (JR.clinitChain RotationAnimation%)
    (let ()
      (let/ec jreturn
        (jreturn (NullRotationAnimation.jnew_3 (AngleInfo.jm_getInstance_1 (JR.get-field f_QUARTER_TOTAL_ANGLE (AngleFactory.jm_getInstance_0))) (CircularIndexUtil.jm_createInstance_1 4) _animationBehavior)))))



