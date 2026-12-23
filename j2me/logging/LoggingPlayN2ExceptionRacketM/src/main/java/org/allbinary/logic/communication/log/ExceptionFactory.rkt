#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2026 AllBinary 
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

(define ExceptionFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.log.ExceptionFactory")))
(define (ExceptionFactory.jclassValue) ExceptionFactory%)
(JR.registerType "ExceptionFactory" ExceptionFactory%)

(define (ExceptionFactory.jinit_0 this)
  (void))
(define (ExceptionFactory.jnew_0)
  (define this (new ExceptionFactory% [jclass "ExceptionFactory"]))
  (ExceptionFactory.jinit_0 this)
  this)

(define (ExceptionFactory.jm_createThrowable_1 _message)
    (let ()
      (let/ec jreturn
        (jreturn (JR.newException "Throwable" _message)))))



