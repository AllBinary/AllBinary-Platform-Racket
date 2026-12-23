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
;; package org.allbinary.business.user.commerce.inventory.basket

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/util/HashSet.rkt"
  "../../../../../../../java/util/Set.rkt"
  "../../../../../../../java/lang/Integer.rkt"
  "../../../../../../../java/lang/Float.rkt"
  "../../../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/business/user/commerce/inventory/item/ItemView.rkt" (ItemView.jnew_2)])
(lazy-require ["./BasketData.rkt" (BasketData.jstatic_BASKET)])
(provide (all-defined-out))

(define BasketReview%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.basket.BasketReview")
    (field [f_items JR.null])
    (define/public (jm_isValid_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/public (jm_addItem_1 _item)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_items this) jm_add_1 _item))))
    (define/public (jm_getItems_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_items this)))))
    (define/public (jm_removeItem_1 _id)
    (let ([_itemArray JR.null][_size JR.null][_item JR.null][_index JR.null])
      (let/ec jreturn
        (set! _itemArray (JR.send (JR.get-field f_items this) jm_toArray_0))
        (set! _size (JR.length _itemArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _item (vector-ref _itemArray _index))
            (when (eq? (JR.send (JR.send _item jm_getId_0) jm_compareTo_1 _id) 0)
                (begin
                (JR.send (JR.get-field f_items this) jm_remove_1 _item))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_adjustItem_2 _id _num)
    (let ([_itemArray JR.null][_size JR.null][_item JR.null][_index JR.null])
      (let/ec jreturn
        (set! _itemArray (JR.send (JR.get-field f_items this) jm_toArray_0))
        (set! _size (JR.length _itemArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _item (vector-ref _itemArray _index))
            (when (eq? (JR.send (JR.send _item jm_getId_0) jm_compareTo_1 _id) 0)
                (begin
                (JR.send _item jm_setNumber_1 _num))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_getTotalWeight_0)
    (let ([_weightFloat JR.null][_itemArray JR.null][_size JR.null][_item JR.null][_index JR.null])
      (let/ec jreturn
        (set! _weightFloat 0.0)
        (set! _itemArray (JR.send (JR.get-field f_items this) jm_toArray_0))
        (set! _size (JR.length _itemArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _item (vector-ref _itemArray _index))
            (set! _weightFloat (JR.f32 (+ _weightFloat (JR.toDouble (JR.send _item jm_getWeight_0))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (JR.str _weightFloat)))))
    (define/public (jm_getNumberOfItems_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_items this) jm_size_0)))))
    (define/public (jm_getIds_0)
    (let ([_idSet JR.null][_itemArray JR.null][_size JR.null][_item JR.null][_index JR.null])
      (let/ec jreturn
        (set! _idSet (HashSet.jnew_0))
        (set! _itemArray (JR.send (JR.get-field f_items this) jm_toArray_0))
        (set! _size (JR.length _itemArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _item (vector-ref _itemArray _index))
            (JR.send _idSet jm_add_1 (JR.send _item jm_getId_0)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _idSet))))
    (define/public (jm_getNumberOf_1 _id)
    (let ([_itemArray JR.null][_size JR.null][_item JR.null][_index JR.null])
      (let/ec jreturn
        (set! _itemArray (JR.send (JR.get-field f_items this) jm_toArray_0))
        (set! _size (JR.length _itemArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _item (vector-ref _itemArray _index))
            (when (eq? (JR.send (JR.send _item jm_getId_0) jm_compareTo_1 _id) 0)
                (begin
                (jreturn (JR.send _item jm_getNumber_0)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn 0))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_node JR.null][_itemArray JR.null][_size JR.null][_item JR.null][_index JR.null])
      (let/ec jreturn
        (set! _node (JR.send _document jm_createElement_1 (BasketData.jstatic_BASKET)))
        (set! _itemArray (JR.send (JR.get-field f_items this) jm_toArray_0))
        (set! _size (JR.length _itemArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _item (vector-ref _itemArray _index))
            (JR.send _node jm_appendChild_1 (JR.send (ItemView.jnew_2 _item (BasicArrayListD.jnew_0)) jm_toXmlNode_1 _document)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _node))))))
(define (BasketReview.jclassValue) BasketReview%)
(JR.registerType "BasketReview" BasketReview%)

(define (BasketReview.jinit_0 this)
    (set-field! f_items this (BasicArrayListD.jnew_0))
    (let ()
      (let/ec jreturn (void))))
(define (BasketReview.jnew_0)
  (define this (new BasketReview% [jclass "BasketReview"]))
  (BasketReview.jinit_0 this)
  this)



