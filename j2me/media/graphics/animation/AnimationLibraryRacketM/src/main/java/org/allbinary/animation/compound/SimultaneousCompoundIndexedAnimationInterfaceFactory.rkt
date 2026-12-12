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
;; package org.allbinary.animation.compound

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./CompoundAnimationInterfaceFactory.rkt")
(lazy-require ["./SimultaneousCompoundIndexedAnimation.rkt" (SimultaneousCompoundIndexedAnimation.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "./CompoundAnimationInterfaceFactory.rkt"))

(define SimultaneousCompoundIndexedAnimationInterfaceFactory%
  (class CompoundAnimationInterfaceFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory")
    (define/override (jm_createArray_1 _size)
    (let ()
      (let/ec jreturn
        (jreturn (JR.newArray JR.null _size)))))
    (define/override (jm_createAnimation_1 _animationArray)
    (let ()
      (let/ec jreturn
        (jreturn (SimultaneousCompoundIndexedAnimation.jnew_2 _animationArray (JR.send (JR.get-field f_animationBehaviorFactory this) jm_getOrCreateInstance_0))))))))
(define (SimultaneousCompoundIndexedAnimationInterfaceFactory.jclassValue) SimultaneousCompoundIndexedAnimationInterfaceFactory%)
(JR.registerType "SimultaneousCompoundIndexedAnimationInterfaceFactory" SimultaneousCompoundIndexedAnimationInterfaceFactory%)

(JR.registerClass! SimultaneousCompoundIndexedAnimationInterfaceFactory% CompoundAnimationInterfaceFactory% #f)

(define (SimultaneousCompoundIndexedAnimationInterfaceFactory.jinit_2 this _basicAnimationInterfaceFactoryInterfaceArray _animationBehaviorFactory)
  (CompoundAnimationInterfaceFactory.jinit_2 this _basicAnimationInterfaceFactoryInterfaceArray _animationBehaviorFactory)
    (let ()
      (let/ec jreturn
        (void))))
(define (SimultaneousCompoundIndexedAnimationInterfaceFactory.jnew_2 _basicAnimationInterfaceFactoryInterfaceArray _animationBehaviorFactory)
  (JR.clinitChain CompoundAnimationInterfaceFactory%)
  (define this (new SimultaneousCompoundIndexedAnimationInterfaceFactory% [jclass "SimultaneousCompoundIndexedAnimationInterfaceFactory"]))
  (SimultaneousCompoundIndexedAnimationInterfaceFactory.jinit_2 this _basicAnimationInterfaceFactoryInterfaceArray _animationBehaviorFactory)
  this)



