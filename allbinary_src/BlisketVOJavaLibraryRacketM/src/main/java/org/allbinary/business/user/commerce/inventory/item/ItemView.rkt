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
  "../../../../../../../java/util/Set.rkt")
(lazy-require ["../../../../../../../org/allbinary/business/user/address/StreetAddressData.rkt" (StreetAddressData.jstatic_NAME)])
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["./ItemData.rkt" (ItemData.jstatic_ITEM)])
(lazy-require ["./BasicItemView.rkt" (BasicItemView.jnew_2)])
(provide (all-defined-out))

(define ItemView%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.item.ItemView")
    (field [f_itemInterface JR.null])
    (field [f_vector JR.null])
    (define/public (jm_toXmlNode_1 _document)
    (let ([_hashMap JR.null][_keySet JR.null][_node JR.null][_basicItemView JR.null][_stringUtil JR.null][_nameArray JR.null][_size JR.null][_name JR.null][_value JR.null][_index JR.null][_shippingAddressNode JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (JR.get-field f_itemInterface this) jm_toHashMap_0))
        (set! _keySet (JR.send _hashMap jm_keySet_0))
        (set! _node (JR.send _document jm_createElement_1 (ItemData.jstatic_ITEM)))
        (set! _basicItemView (BasicItemView.jnew_2 (JR.get-field f_itemInterface this) (JR.get-field f_vector this)))
        (JR.send _node jm_appendChild_1 (JR.send _basicItemView jm_toXmlNode_1 _document))
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (set! _nameArray (JR.send _keySet jm_toArray_0))
        (set! _size (JR.length _nameArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _name (vector-ref _nameArray _index))
            (set! _value (JR.send _hashMap jm_get_1 _name))
            (set! _value (JR.send _stringUtil jm_getNonNull_1 _value))
            (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document _name _value)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _shippingAddressNode (JR.send _document jm_createElement_1 (StreetAddressData.jstatic_NAME)))
        (JR.send _shippingAddressNode jm_appendChild_1 (JR.send (JR.send (JR.get-field f_itemInterface this) jm_getShippingAddress_0) jm_toXmlNode_1 _document))
        (jreturn _node))))))
(define (ItemView.jclassValue) ItemView%)
(JR.registerType "ItemView" ItemView%)

(define (ItemView.jinit_2 this _itemInterface _vector)
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_itemInterface this _itemInterface)
        (JR.set-field! f_vector this _vector))))
(define (ItemView.jnew_2 _itemInterface _vector)
  (define this (new ItemView% [jclass "ItemView"]))
  (ItemView.jinit_2 this _itemInterface _vector)
  this)



