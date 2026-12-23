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

(define EchoResponseTypeThreeData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.response.EchoResponseTypeThreeData")))
(define (EchoResponseTypeThreeData.jclassValue) EchoResponseTypeThreeData%)
(JR.registerType "EchoResponseTypeThreeData" EchoResponseTypeThreeData%)

(define EchoResponseTypeThreeData.jcell_NAME 'jnone)
(define (EchoResponseTypeThreeData.jstatic_NAME)
  (when (eq? EchoResponseTypeThreeData.jcell_NAME 'jnone) (set! EchoResponseTypeThreeData.jcell_NAME "ECHOTYPE3"))
  EchoResponseTypeThreeData.jcell_NAME)
(define (EchoResponseTypeThreeData.jsetstatic_NAME value) (set! EchoResponseTypeThreeData.jcell_NAME value))

(define (EchoResponseTypeThreeData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (EchoResponseTypeThreeData.jnew_0)
  (define this (new EchoResponseTypeThreeData% [jclass "EchoResponseTypeThreeData"]))
  (EchoResponseTypeThreeData.jinit_0 this)
  this)



