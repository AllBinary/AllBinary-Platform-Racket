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
  "./VectorAnimation.rkt")
(lazy-require ["../../../org/allbinary/time/GameTickTimeDelayHelperFactory.rkt" (GameTickTimeDelayHelperFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "./VectorAnimation.rkt"))

(define TimedVectorAnimation%
  (class VectorAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.TimedVectorAnimation")
    (field [f_timeElapsedHelper JR.null])
    (define/override (jm_nextFrame_0)
    (let ()
      (let/ec jreturn
        (when (JR.send (JR.get-field f_timeElapsedHelper this) jm_isTime_1 (JR.get-field f_startTime (GameTickTimeDelayHelperFactory.jm_getInstance_0)))
            (begin
            (super jm_nextFrame_0))))))))
(define (TimedVectorAnimation.jclassValue) TimedVectorAnimation%)
(JR.registerType "TimedVectorAnimation" TimedVectorAnimation%)

(JR.registerClass! TimedVectorAnimation% VectorAnimation% #f)

(define (TimedVectorAnimation.jinit_3 this _currentPoints _basicColor _animationBehavior)
  (VectorAnimation.jinit_3 this _currentPoints _basicColor _animationBehavior)
    (set-field! f_timeElapsedHelper this (TimeDelayHelper.jnew_1 200))
    (let ()
      (let/ec jreturn
        (void))))
(define (TimedVectorAnimation.jnew_3 _currentPoints _basicColor _animationBehavior)
  (JR.clinitChain VectorAnimation%)
  (define this (new TimedVectorAnimation% [jclass "TimedVectorAnimation"]))
  (TimedVectorAnimation.jinit_3 this _currentPoints _basicColor _animationBehavior)
  this)



