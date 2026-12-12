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
(lazy-require ["./CompoundIndexedAnimation.rkt" (CompoundIndexedAnimation.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "./CompoundAnimationInterfaceFactory.rkt"))

(define CompoundIndexedAnimationInterfaceFactory%
  (class CompoundAnimationInterfaceFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.compound.CompoundIndexedAnimationInterfaceFactory")
    (define/override (jm_createArray_1 _size)
    (let ()
      (let/ec jreturn
        (jreturn (JR.newArray JR.null _size)))))
    (define/override (jm_createAnimation_1 _animationArray)
    (let ()
      (let/ec jreturn
        (jreturn (CompoundIndexedAnimation.jnew_2 _animationArray (JR.send (JR.get-field f_animationBehaviorFactory this) jm_getOrCreateInstance_0))))))))
(define (CompoundIndexedAnimationInterfaceFactory.jclassValue) CompoundIndexedAnimationInterfaceFactory%)
(JR.registerType "CompoundIndexedAnimationInterfaceFactory" CompoundIndexedAnimationInterfaceFactory%)

(JR.registerClass! CompoundIndexedAnimationInterfaceFactory% CompoundAnimationInterfaceFactory% #f)

(define (CompoundIndexedAnimationInterfaceFactory.jinit_2 this _basicAnimationInterfaceFactoryInterfaceArray _animationBehaviorFactory)
  (CompoundAnimationInterfaceFactory.jinit_2 this _basicAnimationInterfaceFactoryInterfaceArray _animationBehaviorFactory)
    (let ()
      (let/ec jreturn
        (void))))
(define (CompoundIndexedAnimationInterfaceFactory.jnew_2 _basicAnimationInterfaceFactoryInterfaceArray _animationBehaviorFactory)
  (JR.clinitChain CompoundAnimationInterfaceFactory%)
  (define this (new CompoundIndexedAnimationInterfaceFactory% [jclass "CompoundIndexedAnimationInterfaceFactory"]))
  (CompoundIndexedAnimationInterfaceFactory.jinit_2 this _basicAnimationInterfaceFactoryInterfaceArray _animationBehaviorFactory)
  this)



