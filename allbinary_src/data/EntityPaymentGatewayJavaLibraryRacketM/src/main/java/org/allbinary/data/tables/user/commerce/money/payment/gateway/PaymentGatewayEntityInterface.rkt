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
;; package org.allbinary.data.tables.user.commerce.money.payment.gateway

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../org/allbinary/data/tables/BasicDataTableInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../../org/allbinary/data/tables/BasicDataTableInterface.rkt"))

(define PaymentGatewayEntityInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityInterface")
    (define/public (jm_getPaymentGatewayInterface_2 _storeName _paymentType)
      (raise (JR.newException "AbstractMethodError" "getPaymentGatewayInterface")))
    (define/public (jm_findPaymentTypeVectorByStore_1 _storeName)
      (raise (JR.newException "AbstractMethodError" "findPaymentTypeVectorByStore")))
    (define/public (jm_remove_2 _storeName _paymentType)
      (raise (JR.newException "AbstractMethodError" "remove")))
    (define/public (jm_add_1 _paymentGatewayInterface)
      (raise (JR.newException "AbstractMethodError" "add")))
    (define/public (jm_update_1 _paymentGatewayInterface)
      (raise (JR.newException "AbstractMethodError" "update")))))
(define (PaymentGatewayEntityInterface.jclassValue) PaymentGatewayEntityInterface%)
(JR.registerType "PaymentGatewayEntityInterface" PaymentGatewayEntityInterface%)

(define (PaymentGatewayEntityInterface.jinit_0 this)
  (void))
(define (PaymentGatewayEntityInterface.jnew_0)
  (define this (new PaymentGatewayEntityInterface% [jclass "PaymentGatewayEntityInterface"]))
  (PaymentGatewayEntityInterface.jinit_0 this)
  this)



