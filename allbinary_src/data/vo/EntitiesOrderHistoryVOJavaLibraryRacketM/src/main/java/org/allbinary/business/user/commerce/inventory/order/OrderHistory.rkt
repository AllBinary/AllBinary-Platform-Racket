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
;; package org.allbinary.business.user.commerce.inventory.order

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/util/Date.rkt"
  "../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../java/util/Set.rkt"
  "../../../../../../../java/lang/Long.rkt"
  "./Order.rkt"
  "./OrderHistoryInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/business/user/UserData.rkt" (UserData.jstatic_USERNAME)])
(lazy-require ["../../../../../../../org/allbinary/business/user/address/BillingAddressData.rkt" (BillingAddressData.jstatic_NAME BillingAddressData.jstatic_STREET BillingAddressData.jstatic_CITY BillingAddressData.jstatic_STATE BillingAddressData.jstatic_CODE BillingAddressData.jstatic_COUNTRY BillingAddressData.jstatic_BILLINGADDRESS)])
(lazy-require ["../../../../../../../org/allbinary/business/user/address/ShippingAddressData.rkt" (ShippingAddressData.jstatic_NAME ShippingAddressData.jstatic_STREET ShippingAddressData.jstatic_CITY ShippingAddressData.jstatic_STATE ShippingAddressData.jstatic_CODE ShippingAddressData.jstatic_COUNTRY ShippingAddressData.jstatic_SHIPPINGADDRESS)])
(lazy-require ["../../../../../../../org/allbinary/business/user/address/StreetAddress.rkt" (StreetAddress.jnew_6)])
(lazy-require ["../../../../../../../org/allbinary/business/user/commerce/money/Money.rkt" (Money.jnew_1)])
(lazy-require ["../../../../../../../org/allbinary/business/user/commerce/money/payment/Payment.rkt" (Payment.jnew_1)])
(lazy-require ["../../../../../../../org/allbinary/business/user/commerce/money/payment/PaymentData.rkt" (PaymentData.jstatic_METHOD)])
(lazy-require ["../../../../../../../org/allbinary/business/user/commerce/shipping/ShippingMethodData.rkt" (ShippingMethodData.jstatic_NAME)])
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["./OrderData.rkt" (OrderData.jstatic_ID OrderData.jstatic_CUSTOMERCOMMENT OrderData.jstatic_CUSTOMERCANCELCOMMENT OrderData.jstatic_STORECOMMENT OrderData.jstatic_STORECANCELCOMMENT)])
(lazy-require ["./OrderHistoryData.rkt" (OrderHistoryData.jstatic_ORDERDATE OrderHistoryData.jstatic_SHIPPEDDATE OrderHistoryData.jstatic_TRANSDATE OrderHistoryData.jstatic_CANCELDATE OrderHistoryData.jstatic_ORDERDATEFORMATTED OrderHistoryData.jstatic_SHIPPEDDATEFORMATTED OrderHistoryData.jstatic_TRANSDATEFORMATTED OrderHistoryData.jstatic_CANCELDATEFORMATTED OrderHistoryData.jstatic_STATUS OrderHistoryData.jstatic_SUBTOTAL OrderHistoryData.jstatic_TOTAL OrderHistoryData.jstatic_SHIPPINGCOST OrderHistoryData.jstatic_TAX OrderHistoryData.jstatic_ORDERHISTORY)])
(provide (all-defined-out))
(provide (all-from-out "./Order.rkt"))
(provide (all-from-out "./OrderHistoryInterface.rkt"))

(define OrderHistory%
  (class Order%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.order.OrderHistory")
    (field [f_userName JR.null])
    (field [f_shippingAddress JR.null])
    (field [f_billingAddress JR.null])
    (field [f_payment JR.null])
    (field [f_shipDate JR.null])
    (field [f_orderDate JR.null])
    (field [f_transDate JR.null])
    (field [f_cancelDate JR.null])
    (field [f_status JR.null])
    (field [f_subTotal JR.null])
    (field [f_shippingCost JR.null])
    (field [f_taxes JR.null])
    (field [f_total JR.null])
    (define/public (jm_setUserName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_userName this _value))))
    (define/public (jm_setDefaultShippingAddress_1 _shippingAddress)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_shippingAddress this _shippingAddress))))
    (define/public (jm_setBillingAddress_1 _billingAddress)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_billingAddress this _billingAddress))))
    (define/public (jm_setPaymentInfo_1 _payment)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_payment this _payment))))
    (define/public (jm_setShipDate_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_shipDate this _value))))
    (define/public (jm_setOrderDate_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_orderDate this _value))))
    (define/public (jm_setTransDate_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_transDate this _value))))
    (define/public (jm_setCancelDate_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_cancelDate this _value))))
    (define/public (jm_setStatus_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_status this _value))))
    (define/public (jm_setSubTotal_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_subTotal this _value))))
    (define/public (jm_setShippingCost_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_shippingCost this _value))))
    (define/public (jm_setTaxes_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_taxes this _value))))
    (define/public (jm_setTotal_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_total this _value))))
    (define/public (jm_getUserName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_userName this)))))
    (define/public (jm_getShippingAddress_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_shippingAddress this)))))
    (define/public (jm_getBillingAddress_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_billingAddress this)))))
    (define/public (jm_getPaymentInfo_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_payment this)))))
    (define/public (jm_getShipDate_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_shipDate this)))))
    (define/public (jm_getOrderDate_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_orderDate this)))))
    (define/public (jm_getTransDate_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_transDate this)))))
    (define/public (jm_getCancelDate_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_cancelDate this)))))
    (define/public (jm_getStatus_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_status this)))))
    (define/public (jm_getSubTotal_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_subTotal this)))))
    (define/public (jm_getShippingCost_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_shippingCost this)))))
    (define/public (jm_getTaxes_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_taxes this)))))
    (define/public (jm_getTotal_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_total this)))))
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (UserData.jstatic_USERNAME) (JR.get-field f_userName this))
        (JR.send _hashMap jm_put_2 (OrderHistoryData.jstatic_ORDERDATE) (JR.get-field f_orderDate this))
        (JR.send _hashMap jm_put_2 (OrderHistoryData.jstatic_SHIPPEDDATE) (JR.get-field f_shipDate this))
        (JR.send _hashMap jm_put_2 (OrderHistoryData.jstatic_TRANSDATE) (JR.get-field f_transDate this))
        (JR.send _hashMap jm_put_2 (OrderHistoryData.jstatic_CANCELDATE) (JR.get-field f_cancelDate this))
        (JR.send _hashMap jm_put_2 (OrderHistoryData.jstatic_ORDERDATEFORMATTED) (JR.send (Date.jnew_1 (JR.i64 (JR.toIntegral (JR.get-field f_orderDate this)))) jm_toString_0))
        (JR.send _hashMap jm_put_2 (OrderHistoryData.jstatic_SHIPPEDDATEFORMATTED) (JR.send (Date.jnew_1 (JR.i64 (JR.toIntegral (JR.get-field f_shipDate this)))) jm_toString_0))
        (JR.send _hashMap jm_put_2 (OrderHistoryData.jstatic_TRANSDATEFORMATTED) (JR.send (Date.jnew_1 (JR.i64 (JR.toIntegral (JR.get-field f_transDate this)))) jm_toString_0))
        (JR.send _hashMap jm_put_2 (OrderHistoryData.jstatic_CANCELDATEFORMATTED) (JR.send (Date.jnew_1 (JR.i64 (JR.toIntegral (JR.get-field f_cancelDate this)))) jm_toString_0))
        (JR.send _hashMap jm_put_2 (OrderHistoryData.jstatic_STATUS) (JR.get-field f_status this))
        (JR.send _hashMap jm_put_2 (OrderHistoryData.jstatic_SUBTOTAL) (JR.send (JR.get-field f_subTotal this) jm_toString_0))
        (JR.send _hashMap jm_put_2 (OrderHistoryData.jstatic_TOTAL) (JR.send (JR.get-field f_total this) jm_toString_0))
        (JR.send _hashMap jm_put_2 (OrderHistoryData.jstatic_SHIPPINGCOST) (JR.send (JR.get-field f_shippingCost this) jm_toString_0))
        (JR.send _hashMap jm_put_2 (OrderHistoryData.jstatic_TAX) (JR.send (JR.get-field f_taxes this) jm_toString_0))
        (jreturn _hashMap))))
    (define/override (jm_toXmlNode_1 _document)
    (let ([_hashMap JR.null][_keySet JR.null][_keyArray JR.null][_size JR.null][_node JR.null][_billingAddressNode JR.null][_shippingAddressNode JR.null][_name JR.null][_value JR.null][_i JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send this jm_toHashMap_0))
        (set! _keySet (JR.send _hashMap jm_keySet_0))
        (set! _keyArray (JR.send _keySet jm_toArray_0))
        (set! _size (JR.length _keyArray))
        (set! _node (JR.send _document jm_createElement_1 (OrderHistoryData.jstatic_ORDERHISTORY)))
        (JR.send _node jm_appendChild_1 (super jm_toXmlNode_1 _document))
        (set! _billingAddressNode (JR.send _document jm_createElement_1 (BillingAddressData.jstatic_BILLINGADDRESS)))
        (JR.send _billingAddressNode jm_appendChild_1 (JR.send (JR.get-field f_billingAddress this) jm_toXmlNode_1 _document))
        (set! _shippingAddressNode (JR.send _document jm_createElement_1 (ShippingAddressData.jstatic_SHIPPINGADDRESS)))
        (JR.send _shippingAddressNode jm_appendChild_1 (JR.send (JR.get-field f_shippingAddress this) jm_toXmlNode_1 _document))
        (JR.send _node jm_appendChild_1 _billingAddressNode)
        (JR.send _node jm_appendChild_1 _shippingAddressNode)
        (JR.send _node jm_appendChild_1 (JR.send (JR.get-field f_payment this) jm_toXmlNode_1 _document))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _size)
                (let/ec jcontinue
            (set! _name (vector-ref _keyArray _i))
            (set! _value (JR.send _hashMap jm_get_1 _name))
            (set! _value (JR.send (StringUtil.jm_getInstance_0) jm_getNonNull_1 _value))
            (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document _name _value)))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn _node))))
    (define/override (jm_getPaymentMethod_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getPaymentMethod_0)))))))
(define (OrderHistory.jclassValue) OrderHistory%)
(JR.registerType "OrderHistory" OrderHistory%)

(JR.registerClass! OrderHistory% Order% #f)

(define (OrderHistory.jinit_1 this _basketInterface)
  (Order.jinit_1 this _basketInterface)
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (void))))
(define (OrderHistory.jnew_1 _basketInterface)
  (JR.clinitChain Order%)
  (define this (new OrderHistory% [jclass "OrderHistory"]))
  (OrderHistory.jinit_1 this _basketInterface)
  this)

(define (OrderHistory.jinit_2 this jp1 jp2)
      (cond
        [(and (JR.namedInstance? jp1 "BasketInterface") (or (JR.null? jp2) (is-a? jp2 OrderHistory%)))
         ((lambda (_basketInterface _orderHistory)
  (Order.jinit_6 this (JR.send _orderHistory jm_getStoreName_0) _basketInterface (JR.send _orderHistory jm_getId_0) (JR.send _orderHistory jm_getShippingMethod_0) (JR.send _orderHistory jm_getSpecial_0) (JR.send _orderHistory jm_getPaymentMethod_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_userName this (JR.send _orderHistory jm_getUserName_0))
        (JR.set-field! f_shippingAddress this (JR.send _orderHistory jm_getShippingAddress_0))
        (JR.set-field! f_billingAddress this (JR.send _orderHistory jm_getBillingAddress_0))
        (JR.set-field! f_payment this (JR.send _orderHistory jm_getPaymentInfo_0))
        (JR.set-field! f_shipDate this (JR.send _orderHistory jm_getShipDate_0))
        (JR.set-field! f_orderDate this (JR.send _orderHistory jm_getOrderDate_0))
        (JR.set-field! f_transDate this (JR.send _orderHistory jm_getTransDate_0))
        (JR.set-field! f_cancelDate this (JR.send _orderHistory jm_getCancelDate_0))
        (JR.set-field! f_status this (JR.send _orderHistory jm_getStatus_0))
        (JR.set-field! f_subTotal this (JR.send _orderHistory jm_getSubTotal_0))
        (JR.set-field! f_shippingCost this (JR.send _orderHistory jm_getShippingCost_0))
        (JR.set-field! f_taxes this (JR.send _orderHistory jm_getTaxes_0))
        (JR.set-field! f_total this (JR.send _orderHistory jm_getTotal_0))
        (send this jm_setUserComments_1 (JR.send _orderHistory jm_getUserComments_0))
        (send this jm_setUserCancelComments_1 (JR.send _orderHistory jm_getUserCancelComments_0))
        (send this jm_setStoreComments_1 (JR.send _orderHistory jm_getStoreComments_0))
        (send this jm_setStoreCancelComments_1 (JR.send _orderHistory jm_getStoreCancelComments_0))))) jp1 jp2)]
        [else
         ((lambda (_basketInterface _orderHistoryHashMap)
  (Order.jinit_6 this (JR.send _orderHistoryHashMap jm_get_1 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))) _basketInterface (JR.send _orderHistoryHashMap jm_get_1 (OrderData.jstatic_ID)) (JR.send _orderHistoryHashMap jm_get_1 (ShippingMethodData.jstatic_NAME)) (JR.send _orderHistoryHashMap jm_get_1 (JR.get-field f_SPECIAL (EntryData.jm_getInstance_0))) (JR.send _orderHistoryHashMap jm_get_1 (PaymentData.jstatic_METHOD)))
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_shippingAddress this (StreetAddress.jnew_6 (JR.send _orderHistoryHashMap jm_get_1 (ShippingAddressData.jstatic_NAME)) (JR.send _orderHistoryHashMap jm_get_1 (ShippingAddressData.jstatic_STREET)) (JR.send _orderHistoryHashMap jm_get_1 (ShippingAddressData.jstatic_CITY)) (JR.send _orderHistoryHashMap jm_get_1 (ShippingAddressData.jstatic_STATE)) (JR.send _orderHistoryHashMap jm_get_1 (ShippingAddressData.jstatic_CODE)) (JR.send _orderHistoryHashMap jm_get_1 (ShippingAddressData.jstatic_COUNTRY))))
        (JR.set-field! f_billingAddress this (StreetAddress.jnew_6 (JR.send _orderHistoryHashMap jm_get_1 (BillingAddressData.jstatic_NAME)) (JR.send _orderHistoryHashMap jm_get_1 (BillingAddressData.jstatic_STREET)) (JR.send _orderHistoryHashMap jm_get_1 (BillingAddressData.jstatic_CITY)) (JR.send _orderHistoryHashMap jm_get_1 (BillingAddressData.jstatic_STATE)) (JR.send _orderHistoryHashMap jm_get_1 (BillingAddressData.jstatic_CODE)) (JR.send _orderHistoryHashMap jm_get_1 (BillingAddressData.jstatic_COUNTRY))))
        (JR.set-field! f_payment this (Payment.jnew_1 _orderHistoryHashMap))
        (JR.set-field! f_userName this (JR.send _orderHistoryHashMap jm_get_1 (UserData.jstatic_USERNAME)))
        (JR.set-field! f_orderDate this (JR.send _orderHistoryHashMap jm_get_1 (OrderHistoryData.jstatic_ORDERDATE)))
        (JR.set-field! f_shipDate this (JR.send _orderHistoryHashMap jm_get_1 (OrderHistoryData.jstatic_SHIPPEDDATE)))
        (JR.set-field! f_transDate this (JR.send _orderHistoryHashMap jm_get_1 (OrderHistoryData.jstatic_TRANSDATE)))
        (JR.set-field! f_cancelDate this (JR.send _orderHistoryHashMap jm_get_1 (OrderHistoryData.jstatic_CANCELDATE)))
        (JR.set-field! f_status this (JR.send _orderHistoryHashMap jm_get_1 (OrderHistoryData.jstatic_STATUS)))
        (JR.set-field! f_subTotal this (Money.jnew_1 (JR.send _orderHistoryHashMap jm_get_1 (OrderHistoryData.jstatic_SUBTOTAL))))
        (JR.set-field! f_total this (Money.jnew_1 (JR.send _orderHistoryHashMap jm_get_1 (OrderHistoryData.jstatic_TOTAL))))
        (JR.set-field! f_shippingCost this (Money.jnew_1 (JR.send _orderHistoryHashMap jm_get_1 (OrderHistoryData.jstatic_SHIPPINGCOST))))
        (JR.set-field! f_taxes this (Money.jnew_1 (JR.send _orderHistoryHashMap jm_get_1 (OrderHistoryData.jstatic_TAX))))
        (send this jm_setUserComments_1 (JR.send _orderHistoryHashMap jm_get_1 (OrderData.jstatic_CUSTOMERCOMMENT)))
        (send this jm_setUserCancelComments_1 (JR.send _orderHistoryHashMap jm_get_1 (OrderData.jstatic_CUSTOMERCANCELCOMMENT)))
        (send this jm_setStoreComments_1 (JR.send _orderHistoryHashMap jm_get_1 (OrderData.jstatic_STORECOMMENT)))
        (send this jm_setStoreCancelComments_1 (JR.send _orderHistoryHashMap jm_get_1 (OrderData.jstatic_STORECANCELCOMMENT)))))) jp1 jp2)]))

(define (OrderHistory.jnew_2 jp1 jp2)
  (JR.clinitChain Order%)
  (define this (new OrderHistory% [jclass "OrderHistory"]))
  (OrderHistory.jinit_2 this jp1 jp2)
  this)



