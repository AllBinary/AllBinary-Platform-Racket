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
  "../../../../../../../java/io/Serializable.rkt"
  "../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../java/util/Set.rkt"
  "../../../../../../../java/lang/Boolean.rkt"
  "./OrderInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/business/user/commerce/money/payment/PaymentData.rkt" (PaymentData.jstatic_METHOD)])
(lazy-require ["../../../../../../../org/allbinary/business/user/commerce/shipping/ShippingMethodData.rkt" (ShippingMethodData.jstatic_NAME)])
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["./OrderHistoryData.rkt" (OrderHistoryData.jstatic_MAXIDLEN)])
(lazy-require ["./OrderData.rkt" (OrderData.jstatic_ID OrderData.jstatic_CUSTOMERCOMMENT OrderData.jstatic_CUSTOMERCANCELCOMMENT OrderData.jstatic_STORECOMMENT OrderData.jstatic_STORECANCELCOMMENT OrderData.jstatic_ORDER)])
(provide (all-defined-out))
(provide (all-from-out "./OrderInterface.rkt"))

(define Order%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.order.Order")
    (field [f_basket JR.null])
    (field [f_paymentMethod JR.null])
    (field [f_shippingType JR.null])
    (field [f_storeName JR.null])
    (field [f_special JR.null])
    (field [f_id JR.null])
    (field [f_userComment JR.null])
    (field [f_userCancelComment JR.null])
    (field [f_storeComment JR.null])
    (field [f_storeCancelComment JR.null])
    (define/public (jm_isIdValid_0)
    (let ()
      (let/ec jreturn
        (when (or (or (or (JR.null? (JR.send this jm_getId_0)) (eq? (JR.compareTo (JR.send this jm_getId_0) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))) 0)) (> (string-length (JR.send this jm_getId_0)) (OrderHistoryData.jstatic_MAXIDLEN))) (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isNumber_1 (JR.send this jm_getId_0))))
            (begin
            (jreturn #f)))
        (jreturn #t))))
    (define/public (jm_isValid_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/public (jm_getIdValidationInfo_0)
    (let ([_EMPTY_STRING JR.null])
      (let/ec jreturn
        (set! _EMPTY_STRING (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
        (when (or (or (or (JR.null? (JR.send this jm_getId_0)) (eq? (JR.compareTo (JR.send this jm_getId_0) _EMPTY_STRING) 0)) (> (string-length (JR.send this jm_getId_0)) (OrderHistoryData.jstatic_MAXIDLEN))) (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isNumber_1 (JR.send this jm_getId_0))))
            (begin
            (jreturn (JR.concat (JR.concat "Please enter a valid order Id < " (JR.str (OrderHistoryData.jstatic_MAXIDLEN))) " digits in length.<br>"))))
        (jreturn _EMPTY_STRING))))
    (define/public (jm_setShippingMethod_1 _shippingType)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_shippingType this _shippingType))))
    (define/public (jm_setPaymentMethod_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_paymentMethod this _value))))
    (define/public (jm_setSpecial_1 _special)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_special this _special))))
    (define/public (jm_setId_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_id this _value))))
    (define/public (jm_setStoreName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_storeName this _value))))
    (define/public (jm_setUserComments_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_userComment this _value))))
    (define/public (jm_setUserCancelComments_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_userCancelComment this _value))))
    (define/public (jm_setStoreComments_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_storeComment this _value))))
    (define/public (jm_setStoreCancelComments_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_storeCancelComment this _value))))
    (define/public (jm_getBasket_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_basket this)))))
    (define/public (jm_getShippingMethod_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_shippingType this)))))
    (define/public (jm_getPaymentMethod_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_paymentMethod this)))))
    (define/public (jm_getSpecial_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_special this)))))
    (define/public (jm_getId_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_id this)))))
    (define/public (jm_getStoreName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_storeName this)))))
    (define/public (jm_getUserComments_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_userComment this)))))
    (define/public (jm_getUserCancelComments_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_userCancelComment this)))))
    (define/public (jm_getStoreComments_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_storeComment this)))))
    (define/public (jm_getStoreCancelComments_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_storeCancelComment this)))))
    (define/public (jm_reviewOrder_1 _paymentMethod)
    (let ()
      (let/ec jreturn
        (jreturn "Create your own Order.reviewOrder"))))
    (define/public (jm_viewOrder_1 _paymentMethod)
    (let ()
      (let/ec jreturn
        (jreturn "Create your own Order.viewOrder"))))
    (define/public (jm_emailOrder_3 _userName _paymentMethod _storeFrontInterface)
    (let ()
      (let/ec jreturn
        (jreturn "Create your own Order.emailOrder"))))
    (define/public (jm_toHashMapOrder_0)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (PaymentData.jstatic_METHOD) (JR.get-field f_paymentMethod this))
        (JR.send _hashMap jm_put_2 (ShippingMethodData.jstatic_NAME) (JR.get-field f_shippingType this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0)) (JR.get-field f_storeName this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_SPECIAL (EntryData.jm_getInstance_0)) (JR.get-field f_special this))
        (JR.send _hashMap jm_put_2 (OrderData.jstatic_ID) (JR.get-field f_id this))
        (JR.send _hashMap jm_put_2 (OrderData.jstatic_CUSTOMERCOMMENT) (JR.get-field f_userComment this))
        (JR.send _hashMap jm_put_2 (OrderData.jstatic_CUSTOMERCANCELCOMMENT) (JR.get-field f_userCancelComment this))
        (JR.send _hashMap jm_put_2 (OrderData.jstatic_STORECOMMENT) (JR.get-field f_storeComment this))
        (JR.send _hashMap jm_put_2 (OrderData.jstatic_STORECANCELCOMMENT) (JR.get-field f_storeCancelComment this))
        (jreturn _hashMap))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_hashMap JR.null][_keySet JR.null][_keyArray JR.null][_size JR.null][_node JR.null][_name JR.null][_value JR.null][_i JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send this jm_toHashMapOrder_0))
        (set! _keySet (JR.send _hashMap jm_keySet_0))
        (set! _keyArray (JR.send _keySet jm_toArray_0))
        (set! _size (JR.length _keyArray))
        (set! _node (JR.send _document jm_createElement_1 (OrderData.jstatic_ORDER)))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _size)
                (let/ec jcontinue
            (set! _name (vector-ref _keyArray _i))
            (set! _value (JR.send _hashMap jm_get_1 _name))
            (set! _value (JR.send (StringUtil.jm_getInstance_0) jm_getNonNull_1 _value))
            (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document _name _value)))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn _node))))))
(define (Order.jclassValue) Order%)
(JR.registerType "Order" Order%)

(define (Order.jinit_1 this _basket)
    
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_basket this _basket)
        (JR.set-field! f_id this JR.null)
        (JR.set-field! f_shippingType this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))))
(define (Order.jnew_1 _basket)
  (define this (new Order% [jclass "Order"]))
  (Order.jinit_1 this _basket)
  this)

(define (Order.jinit_6 this _storeName _basket _id _shippingType _special _paymentMethod)
    
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_storeName this _storeName)
        (JR.set-field! f_basket this _basket)
        (JR.set-field! f_id this _id)
        (JR.set-field! f_shippingType this _shippingType)
        (JR.set-field! f_special this _special)
        (JR.set-field! f_paymentMethod this _paymentMethod))))
(define (Order.jnew_6 _storeName _basket _id _shippingType _special _paymentMethod)
  (define this (new Order% [jclass "Order"]))
  (Order.jinit_6 this _storeName _basket _id _shippingType _special _paymentMethod)
  this)



