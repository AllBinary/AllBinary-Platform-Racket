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
;; package org.allbinary.business.user.commerce.money.payment.gateway

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define PaymentGatewaysData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewaysData")))
(define (PaymentGatewaysData.jclassValue) PaymentGatewaysData%)
(JR.registerType "PaymentGatewaysData" PaymentGatewaysData%)

(define PaymentGatewaysData.jcell_NAME 'jnone)
(define (PaymentGatewaysData.jstatic_NAME)
  (when (eq? PaymentGatewaysData.jcell_NAME 'jnone) (set! PaymentGatewaysData.jcell_NAME "PAYMENTGATEWAYS_NAME"))
  PaymentGatewaysData.jcell_NAME)
(define (PaymentGatewaysData.jsetstatic_NAME value) (set! PaymentGatewaysData.jcell_NAME value))

(define (PaymentGatewaysData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (PaymentGatewaysData.jnew_0)
  (define this (new PaymentGatewaysData% [jclass "PaymentGatewaysData"]))
  (PaymentGatewaysData.jinit_0 this)
  this)



