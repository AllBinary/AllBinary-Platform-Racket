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
;; package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.response

(require racket/class racket/lazy-require
  "../../../../../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define EchoResponseTypeOneData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.response.EchoResponseTypeOneData")))
(define (EchoResponseTypeOneData.jclassValue) EchoResponseTypeOneData%)
(JR.registerType "EchoResponseTypeOneData" EchoResponseTypeOneData%)

(define EchoResponseTypeOneData.jcell_NAME 'jnone)
(define (EchoResponseTypeOneData.jstatic_NAME)
  (when (eq? EchoResponseTypeOneData.jcell_NAME 'jnone) (set! EchoResponseTypeOneData.jcell_NAME "ECHOTYPE1"))
  EchoResponseTypeOneData.jcell_NAME)
(define (EchoResponseTypeOneData.jsetstatic_NAME value) (set! EchoResponseTypeOneData.jcell_NAME value))

(define (EchoResponseTypeOneData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (EchoResponseTypeOneData.jnew_0)
  (define this (new EchoResponseTypeOneData% [jclass "EchoResponseTypeOneData"]))
  (EchoResponseTypeOneData.jinit_0 this)
  this)



