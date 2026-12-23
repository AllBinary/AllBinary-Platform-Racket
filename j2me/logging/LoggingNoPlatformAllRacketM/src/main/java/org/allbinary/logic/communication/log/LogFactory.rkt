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
;; package org.allbinary.logic.communication.log

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

;NoPlatform
(define LogFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.log.LogFactory")))
(define (LogFactory.jclassValue) LogFactory%)
(JR.registerType "LogFactory" LogFactory%)

(define (LogFactory.jinit_0 this)
  (void))
(define (LogFactory.jnew_0)
  (define this (new LogFactory% [jclass "LogFactory"]))
  (LogFactory.jinit_0 this)
  this)

(define (LogFactory.jm_getInstanceNoF_3 _specialMessage _anyType _exception)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))

(define (LogFactory.jm_getInstance_4 _specialMessage _anyType _functionName _exception)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))

(define (LogFactory.jm_getInstanceF_3 _specialMessage _anyType _functionName)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))



