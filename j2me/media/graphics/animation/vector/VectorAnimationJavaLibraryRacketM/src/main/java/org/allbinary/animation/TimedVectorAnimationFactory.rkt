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
  "./VectorAnimationFactoryInterface.rkt")
(lazy-require ["./TimedVectorAnimation.rkt" (TimedVectorAnimation.jnew_3)])
(lazy-require ["./AnimationBehavior.rkt" (AnimationBehavior.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./VectorAnimationFactoryInterface.rkt"))

(define TimedVectorAnimationFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.TimedVectorAnimationFactory")
    (define/public (jm_getInstance_2 _points _basicColor)
    (let ()
      (let/ec jreturn
        (jreturn (TimedVectorAnimation.jnew_3 _points _basicColor (AnimationBehavior.jm_getInstance_0))))))))
(define (TimedVectorAnimationFactory.jclassValue) TimedVectorAnimationFactory%)
(JR.registerType "TimedVectorAnimationFactory" TimedVectorAnimationFactory%)

(define (TimedVectorAnimationFactory.jinit_0 this)
  (void))
(define (TimedVectorAnimationFactory.jnew_0)
  (define this (new TimedVectorAnimationFactory% [jclass "TimedVectorAnimationFactory"]))
  (TimedVectorAnimationFactory.jinit_0 this)
  this)



