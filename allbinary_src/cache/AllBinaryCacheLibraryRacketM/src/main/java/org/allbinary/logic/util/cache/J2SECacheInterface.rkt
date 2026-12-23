#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
  "../../../../../java/util/Set.rkt"
  "./AutomaticCacheInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./AutomaticCacheInterface.rkt"))

(define J2SECacheInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.util.cache.J2SECacheInterface")
    (define/public (jm_keySet_0)
      (raise (JR.newException "AbstractMethodError" "keySet")))))
(define (J2SECacheInterface.jclassValue) J2SECacheInterface%)
(JR.registerType "J2SECacheInterface" J2SECacheInterface%)

(define (J2SECacheInterface.jinit_0 this)
  (void))
(define (J2SECacheInterface.jnew_0)
  (define this (new J2SECacheInterface% [jclass "J2SECacheInterface"]))
  (J2SECacheInterface.jinit_0 this)
  this)



