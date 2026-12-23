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
;; package org.allbinary.business.user.commerce.inventory.item

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/util/HashMap.rkt"
  "./BasicItem.rkt"
  "./OrderItemInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/business/user/address/ShippingAddressData.rkt" (ShippingAddressData.jstatic_NAME ShippingAddressData.jstatic_STREET ShippingAddressData.jstatic_CITY ShippingAddressData.jstatic_STATE ShippingAddressData.jstatic_CODE ShippingAddressData.jstatic_COUNTRY)])
(lazy-require ["../../../../../../../org/allbinary/business/user/address/StreetAddress.rkt" (StreetAddress.jnew_0 StreetAddress.jnew_1)])
(lazy-require ["../../../../../../../org/allbinary/business/user/address/StreetAddressData.rkt" (StreetAddressData.jstatic_NAME StreetAddressData.jstatic_STREET StreetAddressData.jstatic_CITY StreetAddressData.jstatic_STATE StreetAddressData.jstatic_CODE StreetAddressData.jstatic_COUNTRY)])
(lazy-require ["../../../../../../../org/allbinary/business/user/commerce/inventory/order/OrderHistoryData.rkt" (OrderHistoryData.jstatic_TAX OrderHistoryData.jstatic_SHIPPEDDATE)])
(lazy-require ["../../../../../../../org/allbinary/business/user/commerce/shipping/ShippingMethodData.rkt" (ShippingMethodData.jstatic_GROUP ShippingMethodData.jstatic_NAME ShippingMethodData.jstatic_COST)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./BasicItem.rkt"))
(provide (all-from-out "./OrderItemInterface.rkt"))

(define Item%
  (class BasicItem%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.item.Item")
    (field [f_group JR.null])
    (field [f_tax JR.null])
    (field [f_shippingType JR.null])
    (field [f_shippingCost JR.null])
    (field [f_shippedDate JR.null])
    (field [f_shippingAddress JR.null])
    (field [f_special JR.null])
    (define/public (jm_setData_1 _itemHashMap)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_group this (JR.send _itemHashMap jm_get_1 (ShippingMethodData.jstatic_GROUP)))
        (JR.set-field! f_tax this (JR.send _itemHashMap jm_get_1 (OrderHistoryData.jstatic_TAX)))
        (JR.set-field! f_shippingType this (JR.send _itemHashMap jm_get_1 (ShippingMethodData.jstatic_NAME)))
        (JR.set-field! f_shippingCost this (JR.send _itemHashMap jm_get_1 (ShippingMethodData.jstatic_COST)))
        (JR.set-field! f_shippedDate this (JR.send _itemHashMap jm_get_1 (OrderHistoryData.jstatic_SHIPPEDDATE)))
        (JR.send _itemHashMap jm_put_2 (StreetAddressData.jstatic_NAME) (JR.send _itemHashMap jm_get_1 (ShippingAddressData.jstatic_NAME)))
        (JR.send _itemHashMap jm_put_2 (StreetAddressData.jstatic_STREET) (JR.send _itemHashMap jm_get_1 (ShippingAddressData.jstatic_STREET)))
        (JR.send _itemHashMap jm_put_2 (StreetAddressData.jstatic_CITY) (JR.send _itemHashMap jm_get_1 (ShippingAddressData.jstatic_CITY)))
        (JR.send _itemHashMap jm_put_2 (StreetAddressData.jstatic_STATE) (JR.send _itemHashMap jm_get_1 (ShippingAddressData.jstatic_STATE)))
        (JR.send _itemHashMap jm_put_2 (StreetAddressData.jstatic_CODE) (JR.send _itemHashMap jm_get_1 (ShippingAddressData.jstatic_CODE)))
        (JR.send _itemHashMap jm_put_2 (StreetAddressData.jstatic_COUNTRY) (JR.send _itemHashMap jm_get_1 (ShippingAddressData.jstatic_COUNTRY)))
        (JR.set-field! f_shippingAddress this (StreetAddress.jnew_1 _itemHashMap)))))
    (define/public (jm_setGroup_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_group this _value))))
    (define/public (jm_setTax_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_tax this _value))))
    (define/public (jm_setShippingType_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_shippingType this _value))))
    (define/public (jm_setShippingCost_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_shippingCost this _value))))
    (define/public (jm_setShippingAddress_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_shippingAddress this _value))))
    (define/public (jm_setSpecial_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_special this _value))))
    (define/public (jm_getGroup_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_group this)))))
    (define/public (jm_getTax_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_tax this)))))
    (define/public (jm_getShippingType_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_shippingType this)))))
    (define/public (jm_getShippingCost_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_shippingCost this)))))
    (define/public (jm_getShippingAddress_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_shippingAddress this)))))
    (define/public (jm_getSpecial_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_special this)))))
    (define/override (jm_toHashMap_0)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (super jm_toHashMap_0))
        (JR.send _hashMap jm_put_2 (ShippingMethodData.jstatic_GROUP) (JR.get-field f_group this))
        (JR.send _hashMap jm_put_2 (OrderHistoryData.jstatic_TAX) (JR.get-field f_tax this))
        (JR.send _hashMap jm_put_2 (ShippingMethodData.jstatic_NAME) (JR.get-field f_shippingType this))
        (JR.send _hashMap jm_put_2 (ShippingMethodData.jstatic_COST) (JR.get-field f_shippingCost this))
        (JR.send _hashMap jm_put_2 (OrderHistoryData.jstatic_SHIPPEDDATE) (JR.get-field f_shippedDate this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_SPECIAL (EntryData.jm_getInstance_0)) (JR.get-field f_special this))
        (jreturn _hashMap))))))
(define (Item.jclassValue) Item%)
(JR.registerType "Item" Item%)

(JR.registerClass! Item% BasicItem% #f)

(define (Item.jinit_1 this _itemHashMap)
  (BasicItem.jinit_1 this _itemHashMap)
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setData_1 _itemHashMap))))
(define (Item.jnew_1 _itemHashMap)
  (JR.clinitChain BasicItem%)
  (define this (new Item% [jclass "Item"]))
  (Item.jinit_1 this _itemHashMap)
  this)

(define (Item.jinit_0 this)
  (BasicItem.jinit_0 this)
    
    
    
    
    
    
    
    (let ([_EMPTY JR.null])
      (let/ec jreturn
        (set! _EMPTY (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
        (JR.set-field! f_group this _EMPTY)
        (JR.set-field! f_tax this _EMPTY)
        (JR.set-field! f_shippingType this _EMPTY)
        (JR.set-field! f_shippingCost this _EMPTY)
        (JR.set-field! f_shippingAddress this (StreetAddress.jnew_0)))))
(define (Item.jnew_0)
  (JR.clinitChain BasicItem%)
  (define this (new Item% [jclass "Item"]))
  (Item.jinit_0 this)
  this)



