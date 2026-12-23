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
  "../../../../../../../../java/util/HashMap.rkt"
  "./PaymentGatewayInterfaceFactoryInterface.rkt")
(lazy-require ["../../../../../../../../org/allbinary/business/user/commerce/money/payment/types/BasicPaymentTypeUtil.rkt" (BasicPaymentTypeUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/http/request/RequestParams.rkt" (RequestParams.jnew_1)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./PaymentGatewayData.rkt" (PaymentGatewayData.jstatic_NAME)])
(provide (all-defined-out))
(provide (all-from-out "./PaymentGatewayInterfaceFactoryInterface.rkt"))

(define PaymentGatewayInterfaceFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterfaceFactory")
    (field [f_logUtil JR.null])
    (define/public (jm_getInstance_1 jp1)
      (cond
        [(and (JR.namedInstance? jp1 "HttpServletRequest"))
         ((lambda (_httpServletRequest)
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PAYMENTERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this "getInstance(HttpServletRequest)" _e)))
            (raise _e)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PAYMENT (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Getting" this (JR.get-field f_GET_INSTANCE _commonStrings))))
            (jreturn (JR.send this jm_getInstance_1 (JR.send (RequestParams.jnew_1 _httpServletRequest) jm_toHashMap_0))))))) jp1)]
        [(and (JR.namedInstance? jp1 "BasicPaymentType"))
         ((lambda (_paymentType)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (JR.toString (PaymentGatewayData.jstatic_NAME)) (JR.send _paymentType jm_getName_0))
        (jreturn (JR.send this jm_getInstance_1 _hashMap))))) jp1)]
        [else
         ((lambda (_hashMap)
    (let ([_commonStrings JR.null][_gatewayName JR.null][_paymentType JR.null][_paymentGatewayInterfaceFactoryInterface JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PAYMENTERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_GET_INSTANCE _commonStrings) _e)))
            (raise _e)))])
            (set! _gatewayName (JR.send _hashMap jm_get_1 (JR.toString (PaymentGatewayData.jstatic_NAME))))
            (set! _paymentType (JR.send (BasicPaymentTypeUtil.jm_getInstance_0) jm_get_1 _gatewayName))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PAYMENT (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat "Getting PaymentGatewayInterface for PaymentType: " (JR.send _paymentType jm_getName_0)) " with: ") (JR.str _hashMap)) this (JR.get-field f_GET_INSTANCE _commonStrings))))
            (set! _paymentGatewayInterfaceFactoryInterface (JR.send _paymentType jm_getPaymentGatewayInterfaceFactoryInterface_0))
            (jreturn (JR.send _paymentGatewayInterfaceFactoryInterface jm_getInstance_1 _hashMap)))))) jp1)]))))
(define (PaymentGatewayInterfaceFactory.jclassValue) PaymentGatewayInterfaceFactory%)
(JR.registerType "PaymentGatewayInterfaceFactory" PaymentGatewayInterfaceFactory%)

(define (PaymentGatewayInterfaceFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (PaymentGatewayInterfaceFactory.jnew_0)
  (define this (new PaymentGatewayInterfaceFactory% [jclass "PaymentGatewayInterfaceFactory"]))
  (PaymentGatewayInterfaceFactory.jinit_0 this)
  this)



