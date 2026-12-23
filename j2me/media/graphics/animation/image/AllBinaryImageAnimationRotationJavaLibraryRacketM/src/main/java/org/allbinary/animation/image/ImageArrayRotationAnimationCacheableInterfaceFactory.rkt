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
  "../../../../org/allbinary/logic/util/cache/CacheableInterfaceFactoryInterface.rkt")
(lazy-require ["../../../../org/allbinary/animation/AnimationBehavior.rkt" (AnimationBehavior.jm_getInstance_0)])
(lazy-require ["./ImageArrayRotationAnimationCacheable.rkt" (ImageArrayRotationAnimationCacheable.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/logic/util/cache/CacheableInterfaceFactoryInterface.rkt"))

(define ImageArrayRotationAnimationCacheableInterfaceFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.ImageArrayRotationAnimationCacheableInterfaceFactory")
    (define/public (jm_getInstance_1 _key)
    (let ()
      (let/ec jreturn
        (jreturn (ImageArrayRotationAnimationCacheable.jnew_2 _key (AnimationBehavior.jm_getInstance_0))))))))
(define (ImageArrayRotationAnimationCacheableInterfaceFactory.jclassValue) ImageArrayRotationAnimationCacheableInterfaceFactory%)
(JR.registerType "ImageArrayRotationAnimationCacheableInterfaceFactory" ImageArrayRotationAnimationCacheableInterfaceFactory%)

(define (ImageArrayRotationAnimationCacheableInterfaceFactory.jinit_0 this)
  (void))
(define (ImageArrayRotationAnimationCacheableInterfaceFactory.jnew_0)
  (define this (new ImageArrayRotationAnimationCacheableInterfaceFactory% [jclass "ImageArrayRotationAnimationCacheableInterfaceFactory"]))
  (ImageArrayRotationAnimationCacheableInterfaceFactory.jinit_0 this)
  this)



