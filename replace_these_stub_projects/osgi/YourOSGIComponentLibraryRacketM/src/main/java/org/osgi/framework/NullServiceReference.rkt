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
  "../../../allbinary_java.rkt")
(lazy-require ["../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define NullServiceReference%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.osgi.framework.NullServiceReference")
    (define/public (jm_getProperty_1 _key)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))))
    (define/public (jm_getPropertyKeys_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (StringUtil.jm_getInstance_0) jm_getArrayInstance_0)))))
    (define/public (jm_compareTo_1 _o)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (NullServiceReference.jclassValue) NullServiceReference%)
(JR.registerType "NullServiceReference" NullServiceReference%)

(define (NullServiceReference.jinit_0 this)
  (void))
(define (NullServiceReference.jnew_0)
  (define this (new NullServiceReference% [jclass "NullServiceReference"]))
  (NullServiceReference.jinit_0 this)
  this)



