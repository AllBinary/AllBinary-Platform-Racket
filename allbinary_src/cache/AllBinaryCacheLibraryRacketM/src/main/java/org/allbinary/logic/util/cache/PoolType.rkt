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

(define PoolType%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.util.cache.PoolType")
    (field [f_cacheType JR.null])
    (define/public (jm_getCacheType_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_cacheType this)))))
    (define/override (jm_toString_0)
    (let ([_POOL_TYPE JR.null])
      (let/ec jreturn
        (set! _POOL_TYPE "PoolType: ")
        (jreturn (JR.concat _POOL_TYPE (JR.send (JR.send this jm_getCacheType_0) jm_toString_0))))))))
(define (PoolType.jclassValue) PoolType%)
(JR.registerType "PoolType" PoolType%)

(define (PoolType.jinit_1 this _cacheType)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_cacheType this _cacheType))))
(define (PoolType.jnew_1 _cacheType)
  (define this (new PoolType% [jclass "PoolType"]))
  (PoolType.jinit_1 this _cacheType)
  this)



