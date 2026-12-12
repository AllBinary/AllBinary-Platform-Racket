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
  "./AnimationInterfaceFactoryInterface.rkt"
  "./ProceduralAnimationInterfaceFactoryInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./AnimationInterfaceFactoryInterface.rkt"))
(provide (all-from-out "./ProceduralAnimationInterfaceFactoryInterface.rkt"))

(define SingletonAnimationInterfaceFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.SingletonAnimationInterfaceFactory")
    (field [f_animationInterface JR.null])
    (define/public (jm_getInstance_1 _instanceId)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_animationInterface this)))))
    (define/public (jm_getInstanceAnimation_1 _animationInterface)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_animationInterface this)))))
    (define/public (jm_setInitialScale_1 _scaleProperties)
    (let ()
      (let/ec jreturn (void))))))
(define (SingletonAnimationInterfaceFactory.jclassValue) SingletonAnimationInterfaceFactory%)
(JR.registerType "SingletonAnimationInterfaceFactory" SingletonAnimationInterfaceFactory%)

(define (SingletonAnimationInterfaceFactory.jinit_1 this _animationInterface)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_animationInterface this _animationInterface))))
(define (SingletonAnimationInterfaceFactory.jnew_1 _animationInterface)
  (define this (new SingletonAnimationInterfaceFactory% [jclass "SingletonAnimationInterfaceFactory"]))
  (SingletonAnimationInterfaceFactory.jinit_1 this _animationInterface)
  this)



