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
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/graphics/opengles/OpenGLFeatureUtil.rkt" (OpenGLFeatureUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.rkt" (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0)])
(lazy-require ["./HealthBar.rkt" (HealthBar.jnew_4)])
(lazy-require ["./HealthBarTwodAnimation.rkt" (HealthBarTwodAnimation.jnew_2)])
(lazy-require ["./Health.rkt" (Health.jstatic_NAME)])
(provide (all-defined-out))

(define HealthBarFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.health.HealthBarFactory")
    (define/public (jm_getInstance_4 _layerInterface _healthInterface _location _direction)
    (let ([_featuredAnimationInterfaceFactoryInterfaceFactory JR.null][_healthBarAnimationInterfaceFactory JR.null])
      (let/ec jreturn
        (if (JR.send (OpenGLFeatureUtil.jm_getInstance_0) jm_isAnyThreed_0)
            (begin
            (set! _featuredAnimationInterfaceFactoryInterfaceFactory (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0))
            (set! _healthBarAnimationInterfaceFactory (JR.send _featuredAnimationInterfaceFactoryInterfaceFactory jm_get_1 (Health.jstatic_NAME)))
            (jreturn (HealthBar.jnew_4 _layerInterface _healthInterface (JR.send _healthBarAnimationInterfaceFactory jm_getInstanceByLocation_2 _layerInterface _location) _direction)))
            (begin
            (jreturn (HealthBar.jnew_4 _layerInterface _healthInterface (HealthBarTwodAnimation.jnew_2 _layerInterface _location) _direction)))))))))
(define (HealthBarFactory.jclassValue) HealthBarFactory%)
(JR.registerType "HealthBarFactory" HealthBarFactory%)

(define (HealthBarFactory.jinit_0 this)
  (void))
(define (HealthBarFactory.jnew_0)
  (define this (new HealthBarFactory% [jclass "HealthBarFactory"]))
  (HealthBarFactory.jinit_0 this)
  this)



