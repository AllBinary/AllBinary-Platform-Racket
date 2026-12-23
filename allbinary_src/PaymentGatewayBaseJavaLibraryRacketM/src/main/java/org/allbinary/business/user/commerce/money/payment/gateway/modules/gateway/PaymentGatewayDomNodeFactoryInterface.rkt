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
;; package org.allbinary.business.user.commerce.money.payment.gateway.modules.gateway

(require racket/class racket/lazy-require
  "../../../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define PaymentGatewayDomNodeFactoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.gateway.modules.gateway.PaymentGatewayDomNodeFactoryInterface")
    (define/public (jm_getInstance_1 _paymentGatewayInterface)
      (raise (JR.newException "AbstractMethodError" "getInstance")))))
(define (PaymentGatewayDomNodeFactoryInterface.jclassValue) PaymentGatewayDomNodeFactoryInterface%)
(JR.registerType "PaymentGatewayDomNodeFactoryInterface" PaymentGatewayDomNodeFactoryInterface%)

(define (PaymentGatewayDomNodeFactoryInterface.jinit_0 this)
  (void))
(define (PaymentGatewayDomNodeFactoryInterface.jnew_0)
  (define this (new PaymentGatewayDomNodeFactoryInterface% [jclass "PaymentGatewayDomNodeFactoryInterface"]))
  (PaymentGatewayDomNodeFactoryInterface.jinit_0 this)
  this)



