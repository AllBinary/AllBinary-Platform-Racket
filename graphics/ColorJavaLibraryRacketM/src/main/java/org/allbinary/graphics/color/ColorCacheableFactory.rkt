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
;; package org.allbinary.graphics.color

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/logic/util/cache/CacheableInterfaceFactoryInterface.rkt")
(lazy-require ["./ColorCacheable.rkt" (ColorCacheable.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/logic/util/cache/CacheableInterfaceFactoryInterface.rkt"))

(define ColorCacheableFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.color.ColorCacheableFactory")
    (define/public (jm_getInstance_1 _key)
    (let ()
      (let/ec jreturn
        (jreturn (ColorCacheable.jnew_1 _key)))))))
(define (ColorCacheableFactory.jclassValue) ColorCacheableFactory%)
(JR.registerType "ColorCacheableFactory" ColorCacheableFactory%)

(define (ColorCacheableFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ColorCacheableFactory.jnew_0)
  (define this (new ColorCacheableFactory% [jclass "ColorCacheableFactory"]))
  (ColorCacheableFactory.jinit_0 this)
  this)



