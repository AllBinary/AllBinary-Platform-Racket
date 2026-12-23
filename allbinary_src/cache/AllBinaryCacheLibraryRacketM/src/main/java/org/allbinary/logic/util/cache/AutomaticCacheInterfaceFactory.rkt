#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2007 AllBinary 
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
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define AutomaticCacheInterfaceFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.util.cache.AutomaticCacheInterfaceFactory")))
(define (AutomaticCacheInterfaceFactory.jclassValue) AutomaticCacheInterfaceFactory%)
(JR.registerType "AutomaticCacheInterfaceFactory" AutomaticCacheInterfaceFactory%)

(define (AutomaticCacheInterfaceFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (AutomaticCacheInterfaceFactory.jnew_0)
  (define this (new AutomaticCacheInterfaceFactory% [jclass "AutomaticCacheInterfaceFactory"]))
  (AutomaticCacheInterfaceFactory.jinit_0 this)
  this)

(define (AutomaticCacheInterfaceFactory.jm_getInstance_3 _cacheableInterfaceFactoryInterface _cacheType _cachePolicy)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "Exception" (JR.concat "No such " (JR.send _cacheType jm_toString_0)))))))



