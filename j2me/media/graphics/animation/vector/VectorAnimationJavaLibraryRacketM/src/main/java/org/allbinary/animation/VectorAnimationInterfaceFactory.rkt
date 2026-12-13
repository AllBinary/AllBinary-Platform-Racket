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
  "./AnimationInterfaceFactoryInterface.rkt")
(lazy-require ["../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["./VectorAnimation.rkt" (VectorAnimation.jnew_3)])
(provide (all-defined-out))
(provide (all-from-out "./AnimationInterfaceFactoryInterface.rkt"))

(define VectorAnimationInterfaceFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.VectorAnimationInterfaceFactory")
    (field [f_currentPoints JR.null])
    (field [f_basicColor JR.null])
    (field [f_animationBehaviorFactory JR.null])
    (define/public (jm_getInstance_1 _instanceId)
    (let ()
      (let/ec jreturn
        (jreturn (VectorAnimation.jnew_3 (JR.get-field f_currentPoints this) (JR.send this jm_getBasicColorP_0) (JR.send (JR.get-field f_animationBehaviorFactory this) jm_getOrCreateInstance_0))))))
    (define/public (jm_setBasicColorP_1 _basicColor)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_basicColor this _basicColor))))
    (define/public (jm_getBasicColorP_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_basicColor this)))))
    (define/public (jm_setInitialScale_1 _scaleProperties)
    (let ()
      (let/ec jreturn (void))))))
(define (VectorAnimationInterfaceFactory.jclassValue) VectorAnimationInterfaceFactory%)
(JR.registerType "VectorAnimationInterfaceFactory" VectorAnimationInterfaceFactory%)

(define (VectorAnimationInterfaceFactory.jinit_3 this _currentPoints _basicColor _animationBehaviorFactory)
    
    (set-field! f_basicColor this (JR.get-field f_WHITE (BasicColorFactory.jm_getInstance_0)))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_currentPoints this _currentPoints)
        (JR.send this jm_setBasicColorP_1 _basicColor)
        (JR.set-field! f_animationBehaviorFactory this _animationBehaviorFactory))))
(define (VectorAnimationInterfaceFactory.jnew_3 _currentPoints _basicColor _animationBehaviorFactory)
  (define this (new VectorAnimationInterfaceFactory% [jclass "VectorAnimationInterfaceFactory"]))
  (VectorAnimationInterfaceFactory.jinit_3 this _currentPoints _basicColor _animationBehaviorFactory)
  this)



