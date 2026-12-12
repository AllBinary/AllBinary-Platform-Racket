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
(lazy-require ["./AutoCompoundRotationAnimation.rkt" (AutoCompoundRotationAnimation.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "./CompoundAnimationInterfaceFactory.rkt"))

(define AutoCompoundRotationAnimationInterfaceFactory%
  (class CompoundAnimationInterfaceFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.compound.AutoCompoundRotationAnimationInterfaceFactory")
    (define/override (jm_createArray_1 _size)
    (let ()
      (let/ec jreturn
        (jreturn (JR.newArray JR.null _size)))))
    (define/override (jm_createAnimation_1 _animationInterfaceArray)
    (let ()
      (let/ec jreturn
        (jreturn (AutoCompoundRotationAnimation.jnew_2 _animationInterfaceArray (JR.send (JR.get-field f_animationBehaviorFactory this) jm_getOrCreateInstance_0))))))))
(define (AutoCompoundRotationAnimationInterfaceFactory.jclassValue) AutoCompoundRotationAnimationInterfaceFactory%)
(JR.registerType "AutoCompoundRotationAnimationInterfaceFactory" AutoCompoundRotationAnimationInterfaceFactory%)

(JR.registerClass! AutoCompoundRotationAnimationInterfaceFactory% CompoundAnimationInterfaceFactory% #f)

(define (AutoCompoundRotationAnimationInterfaceFactory.jinit_2 this _basicAnimationInterfaceFactoryInterfaceArray _animationBehaviorFactory)
  (CompoundAnimationInterfaceFactory.jinit_2 this _basicAnimationInterfaceFactoryInterfaceArray _animationBehaviorFactory)
    (let ()
      (let/ec jreturn
        (void))))
(define (AutoCompoundRotationAnimationInterfaceFactory.jnew_2 _basicAnimationInterfaceFactoryInterfaceArray _animationBehaviorFactory)
  (JR.clinitChain CompoundAnimationInterfaceFactory%)
  (define this (new AutoCompoundRotationAnimationInterfaceFactory% [jclass "AutoCompoundRotationAnimationInterfaceFactory"]))
  (AutoCompoundRotationAnimationInterfaceFactory.jinit_2 this _basicAnimationInterfaceFactoryInterfaceArray _animationBehaviorFactory)
  this)



