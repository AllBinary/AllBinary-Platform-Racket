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
;; package org.allbinary.business.user.commerce.money.payment.gateway.processor

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/business/user/commerce/money/payment/gateway/transaction/PaymentTransactionInterfaceRequestFactory.rkt" (PaymentTransactionInterfaceRequestFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/business/user/commerce/money/payment/types/PaymentTypeUtil.rkt" (PaymentTypeUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define PaymentProcessorInterfaceFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.gateway.processor.PaymentProcessorInterfaceFactory")
    (field [f_logUtil JR.null])
    (define/public (jm_getInstance_1 _transformInfoInterface)
    (let ([_paymentTransactionInterface JR.null][_gatewayName JR.null][_paymentType JR.null][_paymentProcessorInterfaceFactoryInterface JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PAYMENTERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_GET_INSTANCE _commonStrings) _e)))
            (raise _e)))])
            (set! _paymentTransactionInterface (JR.send (PaymentTransactionInterfaceRequestFactory.jm_getInstance_0) jm_getInstance_1 _transformInfoInterface))
            (set! _gatewayName (JR.send (JR.send _paymentTransactionInterface jm_getOrderHistory_0) jm_getPaymentMethod_0))
            (when (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _gatewayName))
                (begin
                (set! _paymentType (JR.send (PaymentTypeUtil.jm_getInstance_0) jm_get_1 _gatewayName))
                (set! _paymentProcessorInterfaceFactoryInterface (JR.send _paymentType jm_getPaymentProcessorInterfaceFactoryInterface_0))
                (jreturn (JR.send _paymentProcessorInterfaceFactoryInterface jm_getInstance_2 _transformInfoInterface _paymentTransactionInterface))))
            (raise (JR.newException "Exception" "Error Getting PaymentProcessorInterface"))))))))
(define (PaymentProcessorInterfaceFactory.jclassValue) PaymentProcessorInterfaceFactory%)
(JR.registerType "PaymentProcessorInterfaceFactory" PaymentProcessorInterfaceFactory%)

(define PaymentProcessorInterfaceFactory.jcell_instance 'jnone)
(define (PaymentProcessorInterfaceFactory.jstatic_instance)
  (when (eq? PaymentProcessorInterfaceFactory.jcell_instance 'jnone) (set! PaymentProcessorInterfaceFactory.jcell_instance (PaymentProcessorInterfaceFactory.jnew_0)))
  PaymentProcessorInterfaceFactory.jcell_instance)
(define (PaymentProcessorInterfaceFactory.jsetstatic_instance value) (set! PaymentProcessorInterfaceFactory.jcell_instance value))

(define (PaymentProcessorInterfaceFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (PaymentProcessorInterfaceFactory.jnew_0)
  (define this (new PaymentProcessorInterfaceFactory% [jclass "PaymentProcessorInterfaceFactory"]))
  (PaymentProcessorInterfaceFactory.jinit_0 this)
  this)

(define (PaymentProcessorInterfaceFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (PaymentProcessorInterfaceFactory.jstatic_instance)))))



