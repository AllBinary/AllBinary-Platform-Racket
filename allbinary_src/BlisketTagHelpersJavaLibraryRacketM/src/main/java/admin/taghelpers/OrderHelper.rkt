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
;; package admin.taghelpers

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt"
  "../../java/util/HashMap.rkt"
  "../../java/lang/Boolean.rkt"
  "./TagHelper.rkt")
(lazy-require ["../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/business/context/modules/storefront/StoreFrontFactory.rkt" (StoreFrontFactory.jm_getInstance_1)])
(lazy-require ["../../org/allbinary/business/user/commerce/inventory/order/OrderProcessorUtil.rkt" (OrderProcessorUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayData.rkt" (PaymentGatewayData.jstatic_NAME)])
(lazy-require ["../../org/allbinary/data/tables/user/commerce/money/payment/gateway/PaymentGatewayEntityFactory.rkt" (PaymentGatewayEntityFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/session/WeblisketSession.rkt" (WeblisketSession.jnew_2)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./TagHelper.rkt"))

(define OrderHelper%
  (class TagHelper%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.OrderHelper")
    (field [f_logUtil JR.null])
    (field [f_weblisketSession JR.null])
    (field [f_storeFrontInterface JR.null])
    (field [f_propertiesHashMap JR.null])
    (field [f_pageContext JR.null])
    (field [f_request JR.null])
    (define/public (jm_setPaymentGateway_0)
    (let ([_paymentGatewayBoolean JR.null][_orderInterface JR.null][_requestPaymentGateway JR.null][_paymentGatewayEntityInterface JR.null][_paymentTypeVector JR.null][_paymentType JR.null][_paymentGatewayInterface JR.null][_paymentGateway JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Failed to set PaymentGateway for Order: ")
                (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_ex (JR.caughtThrowable jerror)])
                    (JR.send _stringBuffer jm_append_1 " Exception Getting")))])
                    (set! _orderInterface (JR.send (JR.get-field f_weblisketSession this) jm_getOrder_0))
                    (when (not (JR.null? _orderInterface))
                        (begin
                        (JR.send _stringBuffer jm_append_1 (JR.send _orderInterface jm_getId_0))
                        (JR.send _stringBuffer jm_append_1 " to: ")
                        (JR.send _stringBuffer jm_append_1 (JR.send _orderInterface jm_getPaymentMethod_0)))))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.send _stringBuffer jm_toString_0) this "setPaymentGateway()" _e)))
            (jreturn #f)))])
            (set! _paymentGatewayBoolean #f)
            (set! _orderInterface (JR.send (JR.get-field f_weblisketSession this) jm_getOrder_0))
            (set! _requestPaymentGateway (JR.send (JR.get-field f_request this) jm_getParameter_1 (JR.toString (PaymentGatewayData.jstatic_NAME))))
            (when (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _requestPaymentGateway))
                (begin
                (JR.send (JR.get-field f_weblisketSession this) jm_setPaymentMethod_1 _requestPaymentGateway)
                (JR.send _orderInterface jm_setPaymentMethod_1 _requestPaymentGateway)
                (set! _paymentGatewayBoolean #t)))
            (set! _paymentGatewayEntityInterface (PaymentGatewayEntityFactory.jm_getInstance_0))
            (set! _paymentTypeVector (JR.send _paymentGatewayEntityInterface jm_findPaymentTypeVectorByStore_1 (JR.send (JR.get-field f_weblisketSession this) jm_getStoreName_0)))
            (when (= (JR.send _paymentTypeVector jm_size_0) 1)
                (begin
                (set! _paymentType (JR.send _paymentTypeVector jm_get_1 0))
                (set! _paymentGatewayInterface (JR.send _paymentGatewayEntityInterface jm_getPaymentGatewayInterface_2 (JR.send (JR.get-field f_weblisketSession this) jm_getStoreName_0) _paymentType))
                (set! _paymentGateway (JR.send _paymentGatewayInterface jm_getName_0))
                (JR.send (JR.get-field f_weblisketSession this) jm_setPaymentMethod_1 _paymentGateway)
                (JR.send _orderInterface jm_setPaymentMethod_1 _paymentGateway)
                (set! _paymentGatewayBoolean #t)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Successfully set PaymentGateway Order: ")
                (JR.send _stringBuffer jm_append_1 (JR.send _orderInterface jm_getId_0))
                (JR.send _stringBuffer jm_append_1 " to: ")
                (JR.send _stringBuffer jm_append_1 (JR.send _orderInterface jm_getPaymentMethod_0))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "setPaymentGateway()")))
            (jreturn _paymentGatewayBoolean)))))
    (define/public (jm_process_0)
    (let ([_order JR.null][_result JR.null][_stringBuffer JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "Failed to Process Order: ")
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_ex (JR.caughtThrowable jerror)])
                (JR.send _stringBuffer jm_append_1 " Exception Getting Id")))])
                (JR.send _stringBuffer jm_append_1 (JR.send (JR.send (JR.get-field f_weblisketSession this) jm_getOrder_0) jm_getId_0)))
            (set! _error (JR.send _stringBuffer jm_toString_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)) _e)))
            (jreturn _error)))])
            (set! _order (JR.send (JR.get-field f_weblisketSession this) jm_getOrder_0))
            (JR.send _order jm_setStoreName_1 (JR.send (JR.get-field f_storeFrontInterface this) jm_getName_0))
            (set! _result (JR.send (OrderProcessorUtil.jm_getInstance_0) jm_process_2 (JR.send (JR.get-field f_weblisketSession this) jm_getUserName_0) _order))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Successfully Processed Order: " _result) this "processOrder()")))
            (jreturn _result)))))))
(define (OrderHelper.jclassValue) OrderHelper%)
(JR.registerType "OrderHelper" OrderHelper%)

(JR.registerClass! OrderHelper% TagHelper% #f)

(define (OrderHelper.jinit_2 this _propertiesHashMap _pageContext)
  (TagHelper.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    (let ([_storeName JR.null])
      (let/ec jreturn
        (JR.set-field! f_propertiesHashMap this _propertiesHashMap)
        (JR.set-field! f_pageContext this _pageContext)
        (JR.set-field! f_request this (JR.send _pageContext jm_getRequest_0))
        (set! _storeName (JR.send _propertiesHashMap jm_get_1 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))))
        (when (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _storeName))
            (begin
            (JR.set-field! f_storeFrontInterface this (StoreFrontFactory.jm_getInstance_1 _storeName))))
        (JR.set-field! f_weblisketSession this (WeblisketSession.jnew_2 (JR.get-field f_propertiesHashMap this) (JR.get-field f_pageContext this))))))
(define (OrderHelper.jnew_2 _propertiesHashMap _pageContext)
  (JR.clinitChain TagHelper%)
  (define this (new OrderHelper% [jclass "OrderHelper"]))
  (OrderHelper.jinit_2 this _propertiesHashMap _pageContext)
  this)



