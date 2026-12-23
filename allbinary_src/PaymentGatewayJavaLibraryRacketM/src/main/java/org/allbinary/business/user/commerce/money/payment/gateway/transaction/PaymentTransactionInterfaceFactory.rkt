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
(lazy-require ["../../../../../../../../../org/allbinary/business/user/commerce/money/payment/types/PaymentTypeUtil.rkt" (PaymentTypeUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define PaymentTransactionInterfaceFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceFactory")
    (field [f_logUtil JR.null])
    (define/public (jm_getInstance_1 _orderReview)
    (let ([_gatewayName JR.null][_paymentType JR.null][_paymentTransactionInterfaceFactoryInterface JR.null][_paymentTransactionInterface JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PAYMENTERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to generate test data" this (JR.get-field f_GET_INSTANCE _commonStrings) _e)))
            (raise _e)))])
            (set! _gatewayName (JR.send _orderReview jm_getPaymentMethod_0))
            (when (not (JR.null? _gatewayName))
                (begin
                (set! _paymentType (JR.send (PaymentTypeUtil.jm_getInstance_0) jm_get_1 _gatewayName))
                (set! _paymentTransactionInterfaceFactoryInterface (JR.send _paymentType jm_getPaymentTransactionInterfaceFactoryInterface_0))
                (set! _paymentTransactionInterface (JR.send _paymentTransactionInterfaceFactoryInterface jm_getInstance_1 _orderReview))
                (jreturn _paymentTransactionInterface)))
            (raise (JR.newException "Exception" (JR.concat (JR.concat "Failed to create PaymentTransactionInterface: " "GatewayName is: ") _gatewayName)))))))))
(define (PaymentTransactionInterfaceFactory.jclassValue) PaymentTransactionInterfaceFactory%)
(JR.registerType "PaymentTransactionInterfaceFactory" PaymentTransactionInterfaceFactory%)

(define PaymentTransactionInterfaceFactory.jcell_instance 'jnone)
(define (PaymentTransactionInterfaceFactory.jstatic_instance)
  (when (eq? PaymentTransactionInterfaceFactory.jcell_instance 'jnone) (set! PaymentTransactionInterfaceFactory.jcell_instance (PaymentTransactionInterfaceFactory.jnew_0)))
  PaymentTransactionInterfaceFactory.jcell_instance)
(define (PaymentTransactionInterfaceFactory.jsetstatic_instance value) (set! PaymentTransactionInterfaceFactory.jcell_instance value))

(define (PaymentTransactionInterfaceFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (PaymentTransactionInterfaceFactory.jnew_0)
  (define this (new PaymentTransactionInterfaceFactory% [jclass "PaymentTransactionInterfaceFactory"]))
  (PaymentTransactionInterfaceFactory.jinit_0 this)
  this)

(define (PaymentTransactionInterfaceFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (PaymentTransactionInterfaceFactory.jstatic_instance)))))



