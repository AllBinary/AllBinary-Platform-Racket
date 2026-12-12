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
  "./CacheInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./CacheInterface.rkt"))

(define AutomaticCacheInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.util.cache.AutomaticCacheInterface")
    (define/public (jm_get_1 _key)
      (raise (JR.newException "AbstractMethodError" "get")))))
(define (AutomaticCacheInterface.jclassValue) AutomaticCacheInterface%)
(JR.registerType "AutomaticCacheInterface" AutomaticCacheInterface%)

(define (AutomaticCacheInterface.jinit_0 this)
  (void))
(define (AutomaticCacheInterface.jnew_0)
  (define this (new AutomaticCacheInterface% [jclass "AutomaticCacheInterface"]))
  (AutomaticCacheInterface.jinit_0 this)
  this)



