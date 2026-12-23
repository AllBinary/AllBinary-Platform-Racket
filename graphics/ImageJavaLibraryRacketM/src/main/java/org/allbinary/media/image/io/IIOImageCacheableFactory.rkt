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
;; package org.allbinary.media.image.io

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/logic/util/cache/CacheableInterfaceFactoryInterface.rkt")
(lazy-require ["./IIOImageCacheable.rkt" (IIOImageCacheable.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/logic/util/cache/CacheableInterfaceFactoryInterface.rkt"))

(define IIOImageCacheableFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.io.IIOImageCacheableFactory")
    (define/public (jm_getInstance_1 _key)
    (let ()
      (let/ec jreturn
        (jreturn (IIOImageCacheable.jnew_1 _key)))))))
(define (IIOImageCacheableFactory.jclassValue) IIOImageCacheableFactory%)
(JR.registerType "IIOImageCacheableFactory" IIOImageCacheableFactory%)

(define (IIOImageCacheableFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (IIOImageCacheableFactory.jnew_0)
  (define this (new IIOImageCacheableFactory% [jclass "IIOImageCacheableFactory"]))
  (IIOImageCacheableFactory.jinit_0 this)
  this)



