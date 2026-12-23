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
;; package org.allbinary.logic.util.cache

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./CacheableInterfaceFactoryInterface.rkt")
(lazy-require ["./BasicArrayListCacheable.rkt" (BasicArrayListCacheable.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./CacheableInterfaceFactoryInterface.rkt"))

(define BasicArrayListCacheableInterfaceFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.util.cache.BasicArrayListCacheableInterfaceFactory")
    (define/public (jm_getInstance_1 _key)
    (let ()
      (let/ec jreturn
        (jreturn (BasicArrayListCacheable.jnew_0)))))))
(define (BasicArrayListCacheableInterfaceFactory.jclassValue) BasicArrayListCacheableInterfaceFactory%)
(JR.registerType "BasicArrayListCacheableInterfaceFactory" BasicArrayListCacheableInterfaceFactory%)

(define (BasicArrayListCacheableInterfaceFactory.jinit_0 this)
  (void))
(define (BasicArrayListCacheableInterfaceFactory.jnew_0)
  (define this (new BasicArrayListCacheableInterfaceFactory% [jclass "BasicArrayListCacheableInterfaceFactory"]))
  (BasicArrayListCacheableInterfaceFactory.jinit_0 this)
  this)



