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
;; package org.allbinary.business.user.commerce.money.payment.types

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayData.rkt" (PaymentGatewayData.jstatic_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE PaymentGatewayData.jstatic_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE)])
(lazy-require ["../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["./PaymentTypeUtil.rkt" (PaymentTypeUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define PaymentType%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.types.PaymentType")
    (field [f_basicPaymentType JR.null])
    (field [f_paymentTransactionInterfaceFactoryInterface JR.null])
    (field [f_paymentProcessorInterfaceFactoryInterface JR.null])
    (define/public (jm_getPaymentTransactionInterfaceFactoryInterface_0)
    (let ()
      (let/ec jreturn
        (when (JR.null? (JR.get-field f_paymentTransactionInterfaceFactoryInterface this))
            (begin
            (raise (JR.newException "Exception" "PaymentTransactionInterfaceFactoryInterface is Null"))))
        (jreturn (JR.get-field f_paymentTransactionInterfaceFactoryInterface this)))))
    (define/public (jm_getPaymentProcessorInterfaceFactoryInterface_0)
    (let ()
      (let/ec jreturn
        (when (JR.null? (JR.get-field f_paymentProcessorInterfaceFactoryInterface this))
            (begin
            (raise (JR.newException "Exception" "PaymentProcessorInterfaceFactoryInterface is Null"))))
        (jreturn (JR.get-field f_paymentProcessorInterfaceFactoryInterface this)))))
    (define/public (jm_toVector_0)
    (let ([_vector JR.null])
      (let/ec jreturn
        (set! _vector (BasicArrayListD.jnew_0))
        (JR.send _vector jm_addAllList_1 (JR.send (JR.send this jm_getBasicPaymentType_0) jm_toVector_0))
        (when (not (JR.null? (JR.get-field f_paymentTransactionInterfaceFactoryInterface this)))
            (begin
            (JR.send _vector jm_add_1 (JR.javaClass (JR.get-field f_paymentTransactionInterfaceFactoryInterface this)))))
        (when (not (JR.null? (JR.get-field f_paymentProcessorInterfaceFactoryInterface this)))
            (begin
            (JR.send _vector jm_add_1 (JR.javaClass (JR.get-field f_paymentProcessorInterfaceFactoryInterface this)))))
        (jreturn _vector))))
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_putAll_1 (JR.send (JR.send this jm_getBasicPaymentType_0) jm_toHashMap_0))
        (when (not (JR.null? (JR.get-field f_paymentTransactionInterfaceFactoryInterface this)))
            (begin
            (JR.send _hashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE)) (JR.javaClass (JR.get-field f_paymentTransactionInterfaceFactoryInterface this)))))
        (when (not (JR.null? (JR.get-field f_paymentProcessorInterfaceFactoryInterface this)))
            (begin
            (JR.send _hashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE)) (JR.javaClass (JR.get-field f_paymentProcessorInterfaceFactoryInterface this)))))
        (jreturn _hashMap))))
    (define/public (jm_getBasicPaymentType_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_basicPaymentType this)))))))
(define (PaymentType.jclassValue) PaymentType%)
(JR.registerType "PaymentType" PaymentType%)

(define (PaymentType.jinit_1 this _basicPaymentType)
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_basicPaymentType this _basicPaymentType)
        (JR.set-field! f_paymentTransactionInterfaceFactoryInterface this JR.null)
        (JR.set-field! f_paymentProcessorInterfaceFactoryInterface this JR.null)
        (JR.send (PaymentTypeUtil.jm_getInstance_0) jm_add_1 this))))
(define (PaymentType.jnew_1 _basicPaymentType)
  (define this (new PaymentType% [jclass "PaymentType"]))
  (PaymentType.jinit_1 this _basicPaymentType)
  this)

(define (PaymentType.jinit_3 this _basicPaymentType _paymentTransactionInterfaceFactoryInterface _paymentProcessorInterfaceFactoryInterface)
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_basicPaymentType this _basicPaymentType)
        (JR.set-field! f_paymentTransactionInterfaceFactoryInterface this _paymentTransactionInterfaceFactoryInterface)
        (JR.set-field! f_paymentProcessorInterfaceFactoryInterface this _paymentProcessorInterfaceFactoryInterface)
        (JR.send (PaymentTypeUtil.jm_getInstance_0) jm_add_1 this))))
(define (PaymentType.jnew_3 _basicPaymentType _paymentTransactionInterfaceFactoryInterface _paymentProcessorInterfaceFactoryInterface)
  (define this (new PaymentType% [jclass "PaymentType"]))
  (PaymentType.jinit_3 this _basicPaymentType _paymentTransactionInterfaceFactoryInterface _paymentProcessorInterfaceFactoryInterface)
  this)



