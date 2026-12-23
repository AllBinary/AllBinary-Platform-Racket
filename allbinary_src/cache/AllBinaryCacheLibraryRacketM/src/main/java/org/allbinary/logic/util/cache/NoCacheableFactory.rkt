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
(provide (all-defined-out))
(provide (all-from-out "./CacheableInterfaceFactoryInterface.rkt"))

(define NoCacheableFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.util.cache.NoCacheableFactory")
    (define/public (jm_getInstance_1 _key)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "Exception" "This Factory Does Not")))))))
(define (NoCacheableFactory.jclassValue) NoCacheableFactory%)
(JR.registerType "NoCacheableFactory" NoCacheableFactory%)

(define (NoCacheableFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (NoCacheableFactory.jnew_0)
  (define this (new NoCacheableFactory% [jclass "NoCacheableFactory"]))
  (NoCacheableFactory.jinit_0 this)
  this)



