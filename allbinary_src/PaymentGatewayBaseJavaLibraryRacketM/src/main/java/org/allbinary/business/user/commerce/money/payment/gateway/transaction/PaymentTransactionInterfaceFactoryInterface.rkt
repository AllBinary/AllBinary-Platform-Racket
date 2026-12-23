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
;; package org.allbinary.business.user.commerce.money.payment.gateway.transaction

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define PaymentTransactionInterfaceFactoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceFactoryInterface")
    (define/public (jm_getInstance_1 _orderHistory)
      (raise (JR.newException "AbstractMethodError" "getInstance")))
    (define/public (jm_getSaleTransaction_1 _tenderType)
      (raise (JR.newException "AbstractMethodError" "getSaleTransaction")))
    (define/public (jm_getCreditTransaction_1 _tenderType)
      (raise (JR.newException "AbstractMethodError" "getCreditTransaction")))
    (define/public (jm_getAuthorizationTransaction_1 _tenderType)
      (raise (JR.newException "AbstractMethodError" "getAuthorizationTransaction")))
    (define/public (jm_getCaptureDelayedTransaction_1 _tenderType)
      (raise (JR.newException "AbstractMethodError" "getCaptureDelayedTransaction")))
    (define/public (jm_getVoidTransaction_1 _tenderType)
      (raise (JR.newException "AbstractMethodError" "getVoidTransaction")))
    (define/public (jm_getInquiryTransaction_1 _tenderType)
      (raise (JR.newException "AbstractMethodError" "getInquiryTransaction")))))
(define (PaymentTransactionInterfaceFactoryInterface.jclassValue) PaymentTransactionInterfaceFactoryInterface%)
(JR.registerType "PaymentTransactionInterfaceFactoryInterface" PaymentTransactionInterfaceFactoryInterface%)

(define (PaymentTransactionInterfaceFactoryInterface.jinit_0 this)
  (void))
(define (PaymentTransactionInterfaceFactoryInterface.jnew_0)
  (define this (new PaymentTransactionInterfaceFactoryInterface% [jclass "PaymentTransactionInterfaceFactoryInterface"]))
  (PaymentTransactionInterfaceFactoryInterface.jinit_0 this)
  this)



