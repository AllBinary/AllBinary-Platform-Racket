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
  "../../../../../../../java/util/Set.rkt"
  "../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./BasicItemData.rkt" (BasicItemData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define BasicItemView%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.item.BasicItemView")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_basicItemData JR.null])
    (field [f_itemInterface JR.null])
    (field [f_vector JR.null])
    (define/public (jm_toXmlNode_1 _document)
    (let ([_hashMap JR.null][_EMPTY_STRING JR.null][_stringUtil JR.null][_keySet JR.null][_node JR.null][_nameArray JR.null][_size2 JR.null][_name JR.null][_value JR.null][_index JR.null][_totalNode JR.null][_size JR.null][_domNodeInterface JR.null][_customNode JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRODUCTSEARCHLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "toXmlNode")))
        (set! _hashMap (JR.send (JR.get-field f_itemInterface this) jm_toHashMap_0))
        (set! _EMPTY_STRING (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
        (JR.send _hashMap jm_put_2 (JR.get-field f_IMAGE (JR.get-field f_basicItemData this)) _EMPTY_STRING)
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (set! _keySet (JR.send _hashMap jm_keySet_0))
        (set! _node (JR.send _document jm_createElement_1 (JR.get-field f_ITEM (JR.get-field f_basicItemData this))))
        (set! _nameArray (JR.send _keySet jm_toArray_0))
        (set! _size2 (JR.length _nameArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size2)
                (let/ec jcontinue
            (set! _name (vector-ref _nameArray _index))
            (set! _value (JR.send _hashMap jm_get_1 _name))
            (set! _value (JR.send _stringUtil jm_getNonNull_1 _value))
            (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document _name _value)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _totalNode (ModDomHelper.jm_createNameValueNodes_3 _document (JR.get-field f_TOTAL (JR.get-field f_basicItemData this)) (JR.toString (JR.send (JR.get-field f_itemInterface this) jm_getTotal_0))))
        (JR.send _node jm_appendChild_1 _totalNode)
        (set! _size (JR.send (JR.get-field f_vector this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _domNodeInterface (JR.send (JR.get-field f_vector this) jm_get_1 _index))
            (set! _customNode (JR.send _domNodeInterface jm_toXmlNode_1 _document))
            (JR.send _node jm_appendChild_1 _customNode))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _node))))
    (define/public (jm_toXmlDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_view_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))))
(define (BasicItemView.jclassValue) BasicItemView%)
(JR.registerType "BasicItemView" BasicItemView%)

(define (BasicItemView.jinit_2 this _itemInterface _vector)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_basicItemData this (BasicItemData.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_itemInterface this _itemInterface)
        (JR.set-field! f_vector this _vector))))
(define (BasicItemView.jnew_2 _itemInterface _vector)
  (define this (new BasicItemView% [jclass "BasicItemView"]))
  (BasicItemView.jinit_2 this _itemInterface _vector)
  this)



