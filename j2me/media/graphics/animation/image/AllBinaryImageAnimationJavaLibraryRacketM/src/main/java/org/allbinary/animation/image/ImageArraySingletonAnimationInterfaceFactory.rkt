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
(lazy-require ["./ImageArrayAnimation.rkt" (ImageArrayAnimation.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/SingletonAnimationInterfaceFactory.rkt"))

(define ImageArraySingletonAnimationInterfaceFactory%
  (class SingletonAnimationInterfaceFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.ImageArraySingletonAnimationInterfaceFactory")))
(define (ImageArraySingletonAnimationInterfaceFactory.jclassValue) ImageArraySingletonAnimationInterfaceFactory%)
(JR.registerType "ImageArraySingletonAnimationInterfaceFactory" ImageArraySingletonAnimationInterfaceFactory%)

(JR.registerClass! ImageArraySingletonAnimationInterfaceFactory% SingletonAnimationInterfaceFactory% #f)

(define (ImageArraySingletonAnimationInterfaceFactory.jinit_1 this _imageArray)
  (SingletonAnimationInterfaceFactory.jinit_1 this (ImageArrayAnimation.jnew_2 _imageArray (AnimationBehavior.jm_getInstance_0)))
    (let ()
      (let/ec jreturn
        (void))))
(define (ImageArraySingletonAnimationInterfaceFactory.jnew_1 _imageArray)
  (JR.clinitChain SingletonAnimationInterfaceFactory%)
  (define this (new ImageArraySingletonAnimationInterfaceFactory% [jclass "ImageArraySingletonAnimationInterfaceFactory"]))
  (ImageArraySingletonAnimationInterfaceFactory.jinit_1 this _imageArray)
  this)



