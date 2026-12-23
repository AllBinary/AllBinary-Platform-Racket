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
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/business/context/modules/storefront/StoreFrontFactory.rkt" (StoreFrontFactory.jm_getInstance_1)])
(lazy-require ["../../../../../../../../../org/allbinary/business/user/address/StreetAddress.rkt" (StreetAddress.jnew_0)])
(lazy-require ["../../../../../../../../../org/allbinary/business/user/commerce/inventory/basket/Basket.rkt" (Basket.jnew_0)])
(lazy-require ["../../../../../../../../../org/allbinary/business/user/commerce/inventory/order/OrderHistory.rkt" (OrderHistory.jnew_1)])
(lazy-require ["../../../../../../../../../org/allbinary/business/user/commerce/money/Money.rkt" (Money.jnew_1)])
(lazy-require ["../../../../../../../../../org/allbinary/business/user/commerce/money/payment/Payment.rkt" (Payment.jnew_0)])
(lazy-require ["../../../../../../../../../org/allbinary/business/user/commerce/money/payment/PaymentData.rkt" (PaymentData.jstatic_TRANSACTIONTYPE PaymentData.jstatic_TENDERTYPE)])
(lazy-require ["../../../../../../../../../org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayData.rkt" (PaymentGatewayData.jstatic_NAME)])
(lazy-require ["../../../../../../../../../org/allbinary/business/user/commerce/money/payment/types/TenderTypeFactory.rkt" (TenderTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/business/user/commerce/money/payment/types/TransactionTypeFactory.rkt" (TransactionTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/data/generator/OrderIdGenerator.rkt" (OrderIdGenerator.jnew_0)])
(lazy-require ["../../../../../../../../../org/allbinary/data/tables/user/commerce/inventory/order/OrderHistoryEntityFactory.rkt" (OrderHistoryEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/http/request/session/WeblisketSession.rkt" (WeblisketSession.jnew_2)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/globals/GLOBALS2.rkt" (GLOBALS2.jstatic_ADMINCOMMAND GLOBALS2.jstatic_AUTHORIZEFORMEVALBODYONERROR)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./PaymentTransactionInterfaceFactory.rkt" (PaymentTransactionInterfaceFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define PaymentTransactionInterfaceRequestFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceRequestFactory")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (define/public (jm_getInstance_1 _transformInfoInterface)
    (let ([_httpTransformInfoInterface JR.null][_pageContext JR.null][_httpServletRequest JR.null][_command JR.null][_propertiesHashMap JR.null][_weblisketSession JR.null][_storeFrontInterface JR.null][_order JR.null][_orderId JR.null][_orderHistoryEntityInterface JR.null][_orderReview JR.null][_orderPaymentInfo JR.null][_paymentTransactionInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PAYMENTERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getPaymentTransactionInterface()" _e)))
            (raise _e)))])
            (set! _httpTransformInfoInterface _transformInfoInterface)
            (set! _pageContext (JR.send _httpTransformInfoInterface jm_getPageContext_0))
            (set! _httpServletRequest (JR.send _pageContext jm_getRequest_0))
            (set! _command (JR.send _httpServletRequest jm_getParameter_1 (GLOBALS2.jstatic_ADMINCOMMAND)))
            (if (and (not (JR.null? _command)) (= (JR.compareTo _command (GLOBALS2.jstatic_AUTHORIZEFORMEVALBODYONERROR)) 0))
                (begin
                (jreturn (JR.send this jm_generateFromTestData_1 _transformInfoInterface)))
                (begin
                (set! _propertiesHashMap (JR.send _httpTransformInfoInterface jm_getPropertiesHashMap_0))
                (set! _weblisketSession (WeblisketSession.jnew_2 _propertiesHashMap _pageContext))
                (set! _storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (JR.send _weblisketSession jm_getStoreName_0)))
                (set! _order (JR.send _weblisketSession jm_getOrder_0))
                (set! _orderId (JR.send _order jm_getId_0))
                (set! _orderHistoryEntityInterface (OrderHistoryEntityFactory.jm_getInstance_0))
                (set! _orderReview (JR.send _orderHistoryEntityInterface jm_getOrder_1 _orderId))
                (set! _orderPaymentInfo (JR.send _orderReview jm_getPaymentInfo_0))
                (JR.send _orderPaymentInfo jm_setTransactionType_1 (JR.toString (JR.get-field f_SALE (TransactionTypeFactory.jm_getInstance_0))))
                (JR.send _orderPaymentInfo jm_setTenderType_1 (JR.toString (JR.get-field f_CREDITCARD (TenderTypeFactory.jm_getInstance_0))))
                (JR.send _orderReview jm_setPaymentInfo_1 _orderPaymentInfo)
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PAYMENT (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _orderReview jm_getId_0) this "getPaymentTransactionInterface()")))
                (set! _paymentTransactionInterface (JR.send (PaymentTransactionInterfaceFactory.jm_getInstance_0) jm_getInstance_1 _orderReview))
                (jreturn _paymentTransactionInterface)))))))
    (define/public (jm_generateFromTestData_1 _transformInfoInterface)
    (let ([_httpTransformInfoInterface JR.null][_propertiesHashMap JR.null][_pageContext JR.null][_weblisketSession JR.null][_storeFrontInterface JR.null][_httpServletRequest JR.null][_gatewayName JR.null][_transactionType JR.null][_tenderType JR.null][_payment JR.null][_orderReview JR.null][_orderId JR.null][_account JR.null][_expirationDate JR.null][_checkNumber JR.null][_driversLicense JR.null][_magneticInkCheckReader JR.null][_aba JR.null][_accountType JR.null][_name JR.null][_street JR.null][_city JR.null][_state JR.null][_zip JR.null][_streetAddress JR.null][_email JR.null][_amount JR.null][_paymentTransactionInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PAYMENTERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "generatePaymentTransactionInterfaceFromTestData()" _e)))
            (raise _e)))])
            (set! _httpTransformInfoInterface _transformInfoInterface)
            (set! _propertiesHashMap (JR.send _httpTransformInfoInterface jm_getPropertiesHashMap_0))
            (set! _pageContext (JR.send _httpTransformInfoInterface jm_getPageContext_0))
            (set! _weblisketSession (WeblisketSession.jnew_2 _propertiesHashMap _pageContext))
            (set! _storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (JR.send _weblisketSession jm_getStoreName_0)))
            (set! _httpServletRequest (JR.send _pageContext jm_getRequest_0))
            (set! _gatewayName (JR.send _weblisketSession jm_getPaymentMethod_0))
            (when (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _gatewayName)
                (begin
                (set! _gatewayName (JR.send _httpServletRequest jm_getParameter_1 (JR.toString (PaymentGatewayData.jstatic_NAME))))))
            (set! _transactionType (JR.send _httpServletRequest jm_getParameter_1 (PaymentData.jstatic_TRANSACTIONTYPE)))
            (set! _tenderType (JR.send _httpServletRequest jm_getParameter_1 (PaymentData.jstatic_TENDERTYPE)))
            (set! _payment (Payment.jnew_0))
            (JR.send _payment jm_setTransactionType_1 _transactionType)
            (JR.send _payment jm_setTenderType_1 _tenderType)
            (set! _orderReview (OrderHistory.jnew_1 (Basket.jnew_0)))
            (JR.send _orderReview jm_setStoreName_1 (JR.send _storeFrontInterface jm_getName_0))
            (JR.send _orderReview jm_setPaymentMethod_1 _gatewayName)
            (JR.send _orderReview jm_setUserName_1 "testing")
            (set! _orderId (JR.send _httpServletRequest jm_getParameter_1 "orderNumber"))
            (if (or (JR.null? _orderId) (= (JR.compareTo _orderId (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))) 0))
                (begin
                (set! _orderId (JR.send (OrderIdGenerator.jnew_0) jm_getNext_0))
                (JR.send _orderReview jm_setId_1 _orderId)
                (set! _account (JR.send _httpServletRequest jm_getParameter_1 "account"))
                (set! _expirationDate (JR.send _httpServletRequest jm_getParameter_1 "expirationDate"))
                (set! _checkNumber (JR.send _httpServletRequest jm_getParameter_1 "checkNumber"))
                (set! _driversLicense (JR.send _httpServletRequest jm_getParameter_1 "driversLicense"))
                (set! _magneticInkCheckReader (JR.send _httpServletRequest jm_getParameter_1 "magneticInkCheckReader"))
                (set! _aba (JR.send _httpServletRequest jm_getParameter_1 "aba"))
                (set! _accountType (JR.send _httpServletRequest jm_getParameter_1 "accountType"))
                (set! _name (JR.send _httpServletRequest jm_getParameter_1 "name"))
                (JR.send _payment jm_setName_1 _name)
                (JR.send _payment jm_setNumber_1 _account)
                (JR.send _payment jm_setExpiration_1 _expirationDate)
                (JR.send _payment jm_setCheckNumber_1 _checkNumber)
                (JR.send _payment jm_setDriversLicense_1 _driversLicense)
                (JR.send _payment jm_setMagneticInkCheckReader_1 _magneticInkCheckReader)
                (JR.send _payment jm_setAba_1 _aba)
                (JR.send _payment jm_setAccountType_1 _accountType)
                (set! _street (JR.send _httpServletRequest jm_getParameter_1 "street"))
                (set! _city (JR.send _httpServletRequest jm_getParameter_1 "city"))
                (set! _state (JR.send _httpServletRequest jm_getParameter_1 "state"))
                (set! _zip (JR.send _httpServletRequest jm_getParameter_1 "zip"))
                (set! _streetAddress (StreetAddress.jnew_0))
                (JR.send _streetAddress jm_setName_1 _name)
                (JR.send _streetAddress jm_setStreet_1 _street)
                (JR.send _streetAddress jm_setCity_1 _city)
                (JR.send _streetAddress jm_setState_1 _state)
                (JR.send _streetAddress jm_setCode_1 _zip)
                (set! _email (JR.send _httpServletRequest jm_getParameter_1 "email"))
                (set! _amount (JR.send _httpServletRequest jm_getParameter_1 "amount"))
                (JR.send _orderReview jm_setTotal_1 (Money.jnew_1 _amount))
                (JR.send _orderReview jm_setBillingAddress_1 _streetAddress))
                (begin
                (JR.send _orderReview jm_setId_1 _orderId)))
            (JR.send _orderReview jm_setPaymentInfo_1 _payment)
            (set! _paymentTransactionInterface (JR.send (PaymentTransactionInterfaceFactory.jm_getInstance_0) jm_getInstance_1 _orderReview))
            (jreturn _paymentTransactionInterface)))))))
(define (PaymentTransactionInterfaceRequestFactory.jclassValue) PaymentTransactionInterfaceRequestFactory%)
(JR.registerType "PaymentTransactionInterfaceRequestFactory" PaymentTransactionInterfaceRequestFactory%)

(define PaymentTransactionInterfaceRequestFactory.jcell_instance 'jnone)
(define (PaymentTransactionInterfaceRequestFactory.jstatic_instance)
  (when (eq? PaymentTransactionInterfaceRequestFactory.jcell_instance 'jnone) (set! PaymentTransactionInterfaceRequestFactory.jcell_instance (PaymentTransactionInterfaceRequestFactory.jnew_0)))
  PaymentTransactionInterfaceRequestFactory.jcell_instance)
(define (PaymentTransactionInterfaceRequestFactory.jsetstatic_instance value) (set! PaymentTransactionInterfaceRequestFactory.jcell_instance value))

(define (PaymentTransactionInterfaceRequestFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (PaymentTransactionInterfaceRequestFactory.jnew_0)
  (define this (new PaymentTransactionInterfaceRequestFactory% [jclass "PaymentTransactionInterfaceRequestFactory"]))
  (PaymentTransactionInterfaceRequestFactory.jinit_0 this)
  this)

(define (PaymentTransactionInterfaceRequestFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (PaymentTransactionInterfaceRequestFactory.jstatic_instance)))))



