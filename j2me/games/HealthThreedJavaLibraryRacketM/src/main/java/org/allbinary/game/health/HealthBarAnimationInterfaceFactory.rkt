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
;; package org.allbinary.game.health

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/AnimationInterfaceFactoryInterface.rkt"
  "../../../../org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.rkt")
(lazy-require ["./HealthBarThreedAnimation.rkt" (HealthBarThreedAnimation.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/AnimationInterfaceFactoryInterface.rkt"))
(provide (all-from-out "../../../../org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.rkt"))

(define HealthBarAnimationInterfaceFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.health.HealthBarAnimationInterfaceFactory")
    (define/public (jm_getInstanceByLocation_2 _layerInterface _location)
    (let ()
      (let/ec jreturn
        (jreturn (HealthBarThreedAnimation.jnew_2 _layerInterface _location)))))
    (define/public (jm_getInstance_1 _instanceId)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_getInstanceAnimation_1 _animationInterface)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_setInitialScale_1 _scaleProperties)
    (let ()
      (let/ec jreturn (void))))))
(define (HealthBarAnimationInterfaceFactory.jclassValue) HealthBarAnimationInterfaceFactory%)
(JR.registerType "HealthBarAnimationInterfaceFactory" HealthBarAnimationInterfaceFactory%)

(define (HealthBarAnimationInterfaceFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (HealthBarAnimationInterfaceFactory.jnew_0)
  (define this (new HealthBarAnimationInterfaceFactory% [jclass "HealthBarAnimationInterfaceFactory"]))
  (HealthBarAnimationInterfaceFactory.jinit_0 this)
  this)



