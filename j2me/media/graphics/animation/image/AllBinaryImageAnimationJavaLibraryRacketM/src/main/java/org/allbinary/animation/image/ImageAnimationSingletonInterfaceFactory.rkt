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
;; package org.allbinary.animation.image

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/SingletonAnimationInterfaceFactory.rkt")
(lazy-require ["../../../../org/allbinary/animation/AnimationBehavior.rkt" (AnimationBehavior.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/image/AnimationFrameToImageUtil.rkt" (AnimationFrameToImageUtil.jm_getInstance_0)])
(lazy-require ["./ImageAnimation.rkt" (ImageAnimation.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/SingletonAnimationInterfaceFactory.rkt"))

(define ImageAnimationSingletonInterfaceFactory%
  (class SingletonAnimationInterfaceFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.ImageAnimationSingletonInterfaceFactory")))
(define (ImageAnimationSingletonInterfaceFactory.jclassValue) ImageAnimationSingletonInterfaceFactory%)
(JR.registerType "ImageAnimationSingletonInterfaceFactory" ImageAnimationSingletonInterfaceFactory%)

(JR.registerClass! ImageAnimationSingletonInterfaceFactory% SingletonAnimationInterfaceFactory% #f)

(define (ImageAnimationSingletonInterfaceFactory.jinit_3 this _animationInterface _width _height)
  (SingletonAnimationInterfaceFactory.jinit_1 this (ImageAnimation.jnew_2 (JR.send (AnimationFrameToImageUtil.jm_getInstance_0) jm_getInstanceWH_3 _width _height _animationInterface) (AnimationBehavior.jm_getInstance_0)))
    (let ()
      (let/ec jreturn
        (void))))
(define (ImageAnimationSingletonInterfaceFactory.jnew_3 _animationInterface _width _height)
  (JR.clinitChain SingletonAnimationInterfaceFactory%)
  (define this (new ImageAnimationSingletonInterfaceFactory% [jclass "ImageAnimationSingletonInterfaceFactory"]))
  (ImageAnimationSingletonInterfaceFactory.jinit_3 this _animationInterface _width _height)
  this)



