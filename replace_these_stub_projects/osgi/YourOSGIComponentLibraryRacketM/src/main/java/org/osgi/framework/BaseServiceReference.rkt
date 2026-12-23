#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
;; package org.osgi.framework

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "./ServiceReference.rkt")
(provide (all-defined-out))
(provide (all-from-out "./ServiceReference.rkt"))

(define BaseServiceReference%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.osgi.framework.BaseServiceReference")
    (define/public (jm_getProperty_1 _key)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getPropertyKeys_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_compareTo_1 _o)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (BaseServiceReference.jclassValue) BaseServiceReference%)
(JR.registerType "BaseServiceReference" BaseServiceReference%)

(define (BaseServiceReference.jinit_0 this)
  (void))
(define (BaseServiceReference.jnew_0)
  (define this (new BaseServiceReference% [jclass "BaseServiceReference"]))
  (BaseServiceReference.jinit_0 this)
  this)



