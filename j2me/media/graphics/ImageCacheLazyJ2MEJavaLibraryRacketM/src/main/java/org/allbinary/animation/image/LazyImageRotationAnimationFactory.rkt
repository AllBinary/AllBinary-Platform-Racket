#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary.animation.image

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/AnimationInterfaceFactoryInterface.rkt")
(lazy-require ["../../../../org/allbinary/animation/AnimationBehaviorFactory.rkt" (AnimationBehaviorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/image/ImageCacheFactory.rkt" (ImageCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/ForcedLogUtil.rkt" (ForcedLogUtil.jm_log_2)])
(lazy-require ["../../../../org/allbinary/media/ScaleProperties.rkt" (ScaleProperties.jstatic_instance)])
(lazy-require ["./LazyImageRotationAnimation.rkt" (LazyImageRotationAnimation.jnew_5)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/AnimationInterfaceFactoryInterface.rkt"))

(define LazyImageRotationAnimationFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.LazyImageRotationAnimationFactory")
    (field [f_layoutIndex 0])
    (field [f_animationInterfaceFactoryInterface JR.null])
    (field [f_scaleProperties JR.null])
    (define/public (jm_getInstance_1 _instanceId)
    (let ()
      (let/ec jreturn
        (if (JR.send (JR.send (JR.get-field f_animationInterfaceFactoryInterface this) jm_getImage_0) jm_isReady_0)
            (begin
            (JR.send (JR.get-field f_animationInterfaceFactoryInterface this) jm_setInitialScale_1 (JR.get-field f_scaleProperties this))
            (jreturn (JR.send (JR.get-field f_animationInterfaceFactoryInterface this) jm_getInstance_1 _instanceId)))
            (begin
            (jreturn (LazyImageRotationAnimation.jnew_5 (JR.get-field f_layoutIndex this) _instanceId (JR.get-field f_scaleProperties this) (JR.get-field f_animationInterfaceFactoryInterface this) (JR.send (JR.get-field f_animationBehaviorFactory (JR.get-field f_animationInterfaceFactoryInterface this)) jm_getOrCreateInstance_0))))))))
    (define/public (jm_setInitialScale_1 _scaleProperties)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_scaleProperties this _scaleProperties))))))
(define (LazyImageRotationAnimationFactory.jclassValue) LazyImageRotationAnimationFactory%)
(JR.registerType "LazyImageRotationAnimationFactory" LazyImageRotationAnimationFactory%)

(define (LazyImageRotationAnimationFactory.jinit_3 this _layoutIndex _associatedLazyAnimationId _animationInterfaceFactoryInterface)
    
    
    (set-field! f_scaleProperties this (ScaleProperties.jstatic_instance))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_layoutIndex this _layoutIndex)
        (JR.set-field! f_animationInterfaceFactoryInterface this _animationInterfaceFactoryInterface)
        (JR.set-field! f_hasAnyLazyAnimationFactories (ImageCacheFactory.jm_getInstance_0) #t)
        (when (eq? (JR.get-field f_animationBehaviorFactory (JR.get-field f_animationInterfaceFactoryInterface this)) (AnimationBehaviorFactory.jm_getInstance_0))
            (begin
            (ForcedLogUtil.jm_log_2 "Using default AnimationBehaviorFactory with IndexedAnimationFactory" this))))))
(define (LazyImageRotationAnimationFactory.jnew_3 _layoutIndex _associatedLazyAnimationId _animationInterfaceFactoryInterface)
  (define this (new LazyImageRotationAnimationFactory% [jclass "LazyImageRotationAnimationFactory"]))
  (LazyImageRotationAnimationFactory.jinit_3 this _layoutIndex _associatedLazyAnimationId _animationInterfaceFactoryInterface)
  this)



