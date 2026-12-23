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
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/util/HashMap.rkt")
(provide (all-defined-out))

(define PaymentGatewayInterfaceFactoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterfaceFactoryInterface")
    (define/public (jm_getInstance_1 _hashMap)
      (raise (JR.newException "AbstractMethodError" "getInstance")))))
(define (PaymentGatewayInterfaceFactoryInterface.jclassValue) PaymentGatewayInterfaceFactoryInterface%)
(JR.registerType "PaymentGatewayInterfaceFactoryInterface" PaymentGatewayInterfaceFactoryInterface%)

(define (PaymentGatewayInterfaceFactoryInterface.jinit_0 this)
  (void))
(define (PaymentGatewayInterfaceFactoryInterface.jnew_0)
  (define this (new PaymentGatewayInterfaceFactoryInterface% [jclass "PaymentGatewayInterfaceFactoryInterface"]))
  (PaymentGatewayInterfaceFactoryInterface.jinit_0 this)
  this)



