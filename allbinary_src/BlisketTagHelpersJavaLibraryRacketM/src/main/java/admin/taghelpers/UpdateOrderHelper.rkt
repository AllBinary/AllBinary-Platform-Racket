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
  "./TagHelper.rkt")
(lazy-require ["../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/business/user/UserData.rkt" (UserData.jstatic_USERNAME)])
(lazy-require ["../../org/allbinary/business/user/address/BillingAddressData.rkt" (BillingAddressData.jstatic_NAME BillingAddressData.jstatic_STREET BillingAddressData.jstatic_CITY BillingAddressData.jstatic_STATE BillingAddressData.jstatic_CODE BillingAddressData.jstatic_COUNTRY)])
(lazy-require ["../../org/allbinary/business/user/address/ShippingAddressData.rkt" (ShippingAddressData.jstatic_NAME ShippingAddressData.jstatic_STREET ShippingAddressData.jstatic_CITY ShippingAddressData.jstatic_STATE ShippingAddressData.jstatic_CODE ShippingAddressData.jstatic_COUNTRY)])
(lazy-require ["../../org/allbinary/business/user/commerce/inventory/order/OrderData.rkt" (OrderData.jstatic_CUSTOMERCOMMENT OrderData.jstatic_CUSTOMERCANCELCOMMENT OrderData.jstatic_STORECOMMENT OrderData.jstatic_STORECANCELCOMMENT OrderData.jstatic_ID)])
(lazy-require ["../../org/allbinary/business/user/commerce/inventory/order/OrderHistoryData.rkt" (OrderHistoryData.jstatic_SHIPPEDDATE OrderHistoryData.jstatic_ORDERDATE OrderHistoryData.jstatic_TRANSDATE OrderHistoryData.jstatic_CANCELDATE OrderHistoryData.jstatic_STATUS OrderHistoryData.jstatic_SUBTOTAL OrderHistoryData.jstatic_SHIPPINGCOST OrderHistoryData.jstatic_TAX OrderHistoryData.jstatic_TOTAL)])
(lazy-require ["../../org/allbinary/business/user/commerce/money/payment/PaymentData.rkt" (PaymentData.jstatic_NUMBER PaymentData.jstatic_METHOD PaymentData.jstatic_NAME PaymentData.jstatic_TYPE PaymentData.jstatic_EXPIRATION)])
(lazy-require ["../../org/allbinary/business/user/commerce/shipping/ShippingMethodData.rkt" (ShippingMethodData.jstatic_NAME)])
(lazy-require ["../../org/allbinary/data/tables/user/commerce/inventory/order/OrderHistoryEntityFactory.rkt" (OrderHistoryEntityFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./TagHelper.rkt"))

(define UpdateOrderHelper%
  (class TagHelper%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.UpdateOrderHelper")
    (field [f_logUtil JR.null])
    (field [f_request JR.null])
    (field [f_entryId JR.null])
    (field [f_orderId JR.null])
    (field [f_userName JR.null])
    (field [f_storeName JR.null])
    (field [f_shipDate JR.null])
    (field [f_orderDate JR.null])
    (field [f_transDate JR.null])
    (field [f_cancelDate JR.null])
    (field [f_status JR.null])
    (field [f_paymentMethod JR.null])
    (field [f_name JR.null])
    (field [f_type JR.null])
    (field [f_expiration JR.null])
    (field [f_number JR.null])
    (field [f_encryption JR.null])
    (field [f_billingName JR.null])
    (field [f_billingStreet JR.null])
    (field [f_billingCity JR.null])
    (field [f_billingState JR.null])
    (field [f_billingCode JR.null])
    (field [f_billingCountry JR.null])
    (field [f_shippingName JR.null])
    (field [f_shippingStreet JR.null])
    (field [f_shippingCity JR.null])
    (field [f_shippingState JR.null])
    (field [f_shippingCode JR.null])
    (field [f_shippingCountry JR.null])
    (field [f_shippingMethodName JR.null])
    (field [f_subTotal JR.null])
    (field [f_shippingCost JR.null])
    (field [f_tax JR.null])
    (field [f_total JR.null])
    (field [f_special JR.null])
    (field [f_userComment JR.null])
    (field [f_userCancelComment JR.null])
    (field [f_storeComment JR.null])
    (field [f_storeCancelComment JR.null])
    (define/public (jm_getFormData_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_entryId this (JR.send (JR.get-field f_request this) jm_getParameter_1 (JR.get-field f_ID (EntryData.jm_getInstance_0))))
        (JR.set-field! f_orderId this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderData.jstatic_ID)))
        (JR.set-field! f_userName this (JR.send (JR.get-field f_request this) jm_getParameter_1 (UserData.jstatic_USERNAME)))
        (JR.set-field! f_storeName this (JR.send (JR.get-field f_request this) jm_getParameter_1 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))))
        (JR.set-field! f_shipDate this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderHistoryData.jstatic_SHIPPEDDATE)))
        (JR.set-field! f_orderDate this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderHistoryData.jstatic_ORDERDATE)))
        (JR.set-field! f_transDate this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderHistoryData.jstatic_TRANSDATE)))
        (JR.set-field! f_cancelDate this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderHistoryData.jstatic_CANCELDATE)))
        (JR.set-field! f_status this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderHistoryData.jstatic_STATUS)))
        (JR.set-field! f_paymentMethod this (JR.send (JR.get-field f_request this) jm_getParameter_1 (PaymentData.jstatic_METHOD)))
        (JR.set-field! f_name this (JR.send (JR.get-field f_request this) jm_getParameter_1 (PaymentData.jstatic_NAME)))
        (JR.set-field! f_type this (JR.send (JR.get-field f_request this) jm_getParameter_1 (PaymentData.jstatic_TYPE)))
        (JR.set-field! f_expiration this (JR.send (JR.get-field f_request this) jm_getParameter_1 (PaymentData.jstatic_EXPIRATION)))
        (JR.set-field! f_number this (JR.send (JR.get-field f_request this) jm_getParameter_1 (PaymentData.jstatic_NUMBER)))
        (JR.set-field! f_encryption this (JR.send (JR.get-field f_request this) jm_getParameter_1 (JR.get-field f_ENCRYPTION (EntryData.jm_getInstance_0))))
        (JR.set-field! f_billingName this (JR.send (JR.get-field f_request this) jm_getParameter_1 (BillingAddressData.jstatic_NAME)))
        (JR.set-field! f_billingStreet this (JR.send (JR.get-field f_request this) jm_getParameter_1 (BillingAddressData.jstatic_STREET)))
        (JR.set-field! f_billingCity this (JR.send (JR.get-field f_request this) jm_getParameter_1 (BillingAddressData.jstatic_CITY)))
        (JR.set-field! f_billingState this (JR.send (JR.get-field f_request this) jm_getParameter_1 (BillingAddressData.jstatic_STATE)))
        (JR.set-field! f_billingCode this (JR.send (JR.get-field f_request this) jm_getParameter_1 (BillingAddressData.jstatic_CODE)))
        (JR.set-field! f_billingCountry this (JR.send (JR.get-field f_request this) jm_getParameter_1 (BillingAddressData.jstatic_COUNTRY)))
        (JR.set-field! f_shippingName this (JR.send (JR.get-field f_request this) jm_getParameter_1 (ShippingAddressData.jstatic_NAME)))
        (JR.set-field! f_shippingStreet this (JR.send (JR.get-field f_request this) jm_getParameter_1 (ShippingAddressData.jstatic_STREET)))
        (JR.set-field! f_shippingCity this (JR.send (JR.get-field f_request this) jm_getParameter_1 (ShippingAddressData.jstatic_CITY)))
        (JR.set-field! f_shippingState this (JR.send (JR.get-field f_request this) jm_getParameter_1 (ShippingAddressData.jstatic_STATE)))
        (JR.set-field! f_shippingCode this (JR.send (JR.get-field f_request this) jm_getParameter_1 (ShippingAddressData.jstatic_CODE)))
        (JR.set-field! f_shippingCountry this (JR.send (JR.get-field f_request this) jm_getParameter_1 (ShippingAddressData.jstatic_COUNTRY)))
        (JR.set-field! f_shippingMethodName this (JR.send (JR.get-field f_request this) jm_getParameter_1 (ShippingMethodData.jstatic_NAME)))
        (JR.set-field! f_subTotal this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderHistoryData.jstatic_SUBTOTAL)))
        (JR.set-field! f_shippingCost this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderHistoryData.jstatic_SHIPPINGCOST)))
        (JR.set-field! f_tax this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderHistoryData.jstatic_TAX)))
        (JR.set-field! f_total this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderHistoryData.jstatic_TOTAL)))
        (JR.set-field! f_special this (JR.send (JR.get-field f_request this) jm_getParameter_1 (JR.get-field f_SPECIAL (EntryData.jm_getInstance_0))))
        (JR.set-field! f_userComment this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderData.jstatic_CUSTOMERCOMMENT)))
        (JR.set-field! f_userCancelComment this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderData.jstatic_CUSTOMERCANCELCOMMENT)))
        (JR.set-field! f_storeComment this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderData.jstatic_STORECOMMENT)))
        (JR.set-field! f_storeCancelComment this (JR.send (JR.get-field f_request this) jm_getParameter_1 (OrderData.jstatic_STORECANCELCOMMENT))))))
    (define/public (jm_update_0)
    (let ([_success JR.null][_orderHashMap JR.null][_whereHashMap JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to update order table")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "update()" _e)))
            (jreturn _error)))])
            (set! _success "Successful update")
            (set! _orderHashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (set! _whereHashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (JR.send _orderHashMap jm_put_2 (JR.get-field f_ID (EntryData.jm_getInstance_0)) (JR.get-field f_entryId this))
            (JR.send _orderHashMap jm_put_2 (OrderData.jstatic_ID) (JR.get-field f_orderId this))
            (JR.send _orderHashMap jm_put_2 (UserData.jstatic_USERNAME) (JR.get-field f_userName this))
            (JR.send _orderHashMap jm_put_2 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0)) (JR.get-field f_storeName this))
            (JR.send _orderHashMap jm_put_2 (OrderHistoryData.jstatic_SHIPPEDDATE) (JR.get-field f_shipDate this))
            (JR.send _orderHashMap jm_put_2 (OrderHistoryData.jstatic_ORDERDATE) (JR.get-field f_orderDate this))
            (JR.send _orderHashMap jm_put_2 (OrderHistoryData.jstatic_TRANSDATE) (JR.get-field f_transDate this))
            (JR.send _orderHashMap jm_put_2 (OrderHistoryData.jstatic_CANCELDATE) (JR.get-field f_cancelDate this))
            (JR.send _orderHashMap jm_put_2 (OrderHistoryData.jstatic_STATUS) (JR.get-field f_status this))
            (JR.send _orderHashMap jm_put_2 (PaymentData.jstatic_METHOD) (JR.get-field f_paymentMethod this))
            (JR.send _orderHashMap jm_put_2 (PaymentData.jstatic_NAME) (JR.get-field f_name this))
            (JR.send _orderHashMap jm_put_2 (PaymentData.jstatic_TYPE) (JR.get-field f_type this))
            (JR.send _orderHashMap jm_put_2 (PaymentData.jstatic_EXPIRATION) (JR.get-field f_expiration this))
            (JR.send _orderHashMap jm_put_2 (BillingAddressData.jstatic_NAME) (JR.get-field f_billingName this))
            (JR.send _orderHashMap jm_put_2 (BillingAddressData.jstatic_STREET) (JR.get-field f_billingStreet this))
            (JR.send _orderHashMap jm_put_2 (BillingAddressData.jstatic_CITY) (JR.get-field f_billingCity this))
            (JR.send _orderHashMap jm_put_2 (BillingAddressData.jstatic_STATE) (JR.get-field f_billingState this))
            (JR.send _orderHashMap jm_put_2 (BillingAddressData.jstatic_CODE) (JR.get-field f_billingCode this))
            (JR.send _orderHashMap jm_put_2 (BillingAddressData.jstatic_COUNTRY) (JR.get-field f_billingCountry this))
            (JR.send _orderHashMap jm_put_2 (ShippingAddressData.jstatic_NAME) (JR.get-field f_shippingName this))
            (JR.send _orderHashMap jm_put_2 (ShippingAddressData.jstatic_STREET) (JR.get-field f_shippingStreet this))
            (JR.send _orderHashMap jm_put_2 (ShippingAddressData.jstatic_CITY) (JR.get-field f_shippingCity this))
            (JR.send _orderHashMap jm_put_2 (ShippingAddressData.jstatic_STATE) (JR.get-field f_shippingState this))
            (JR.send _orderHashMap jm_put_2 (ShippingAddressData.jstatic_CODE) (JR.get-field f_shippingCode this))
            (JR.send _orderHashMap jm_put_2 (ShippingAddressData.jstatic_COUNTRY) (JR.get-field f_shippingCountry this))
            (JR.send _orderHashMap jm_put_2 (ShippingMethodData.jstatic_NAME) (JR.get-field f_shippingMethodName this))
            (JR.send _orderHashMap jm_put_2 (OrderHistoryData.jstatic_SUBTOTAL) (JR.get-field f_subTotal this))
            (JR.send _orderHashMap jm_put_2 (OrderHistoryData.jstatic_SHIPPINGCOST) (JR.get-field f_shippingCost this))
            (JR.send _orderHashMap jm_put_2 (OrderHistoryData.jstatic_TAX) (JR.get-field f_tax this))
            (JR.send _orderHashMap jm_put_2 (OrderHistoryData.jstatic_TOTAL) (JR.get-field f_total this))
            (JR.send _orderHashMap jm_put_2 (JR.get-field f_SPECIAL (EntryData.jm_getInstance_0)) (JR.get-field f_special this))
            (JR.send _orderHashMap jm_put_2 (OrderData.jstatic_CUSTOMERCOMMENT) (JR.get-field f_userComment this))
            (JR.send _orderHashMap jm_put_2 (OrderData.jstatic_CUSTOMERCANCELCOMMENT) (JR.get-field f_userCancelComment this))
            (JR.send _orderHashMap jm_put_2 (OrderData.jstatic_STORECOMMENT) (JR.get-field f_storeComment this))
            (JR.send _orderHashMap jm_put_2 (OrderData.jstatic_STORECANCELCOMMENT) (JR.get-field f_storeCancelComment this))
            (JR.send _whereHashMap jm_put_2 (OrderData.jstatic_ID) (JR.get-field f_orderId this))
            (JR.send (OrderHistoryEntityFactory.jm_getInstance_0) jm_update_2 _whereHashMap _orderHashMap)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "update()")))
            (jreturn _success)))))))
(define (UpdateOrderHelper.jclassValue) UpdateOrderHelper%)
(JR.registerType "UpdateOrderHelper" UpdateOrderHelper%)

(JR.registerClass! UpdateOrderHelper% TagHelper% #f)

(define (UpdateOrderHelper.jinit_2 this _hashMap _pageContext)
  (TagHelper.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_request this (JR.send _pageContext jm_getRequest_0))
        (JR.send this jm_getFormData_0))))
(define (UpdateOrderHelper.jnew_2 _hashMap _pageContext)
  (JR.clinitChain TagHelper%)
  (define this (new UpdateOrderHelper% [jclass "UpdateOrderHelper"]))
  (UpdateOrderHelper.jinit_2 this _hashMap _pageContext)
  this)



