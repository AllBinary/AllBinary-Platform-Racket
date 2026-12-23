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

(define EchoResponseTypeTwoData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.response.EchoResponseTypeTwoData")))
(define (EchoResponseTypeTwoData.jclassValue) EchoResponseTypeTwoData%)
(JR.registerType "EchoResponseTypeTwoData" EchoResponseTypeTwoData%)

(define EchoResponseTypeTwoData.jcell_NAME 'jnone)
(define (EchoResponseTypeTwoData.jstatic_NAME)
  (when (eq? EchoResponseTypeTwoData.jcell_NAME 'jnone) (set! EchoResponseTypeTwoData.jcell_NAME "ECHOTYPE2"))
  EchoResponseTypeTwoData.jcell_NAME)
(define (EchoResponseTypeTwoData.jsetstatic_NAME value) (set! EchoResponseTypeTwoData.jcell_NAME value))

(define (EchoResponseTypeTwoData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (EchoResponseTypeTwoData.jnew_0)
  (define this (new EchoResponseTypeTwoData% [jclass "EchoResponseTypeTwoData"]))
  (EchoResponseTypeTwoData.jinit_0 this)
  this)



