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
  "../../../../../../../java/io/Serializable.rkt"
  "../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../java/util/Set.rkt"
  "../../../../../../../java/lang/Integer.rkt"
  "../../../../../../../java/lang/Float.rkt"
  "./BasketInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/business/user/commerce/money/Money.rkt" (Money.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntity.rkt" (InventoryEntity.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntityFactory.rkt" (InventoryEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./BasketInterface.rkt"))

(define Basket%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.basket.Basket")
    (field [f_items JR.null])
    (define/public (jm_addItem_2 _id _num)
    (let ([_oldNumStr JR.null][_oldNumInt JR.null][_numInt JR.null][_newNumInt JR.null])
      (let/ec jreturn
        (if (JR.send (JR.get-field f_items this) jm_containsKey_1 _id)
            (begin
            (set! _oldNumStr (JR.copyString (JR.send (JR.get-field f_items this) jm_get_1 _id)))
            (set! _oldNumInt (Integer.jm_valueOf_1 _oldNumStr))
            (set! _numInt (Integer.jm_valueOf_1 _num))
            (set! _newNumInt (JR.i32 (+ (JR.i32 (JR.toIntegral _oldNumInt)) (JR.i32 (JR.toIntegral _numInt)))))
            (JR.send (JR.get-field f_items this) jm_put_2 _id (JR.str _newNumInt)))
            (begin
            (JR.send (JR.get-field f_items this) jm_put_2 _id _num))))))
    (define/public (jm_removeItem_1 _id)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_items this) jm_remove_1 _id))))
    (define/public (jm_adjustItem_2 _id _num)
    (let ()
      (let/ec jreturn
        (if (> (JR.valueCall (Integer.jm_valueOf_1 _num) 'jm_intValue_0) 0)
            (begin
            (JR.send (JR.get-field f_items this) jm_put_2 _id _num))
            (begin
            (JR.send (JR.get-field f_items this) jm_remove_1 _id))))))
    (define/public (jm_getTotalWeight_0)
    (let ([_itemsAndNumberInBasket JR.null][_totalWeight JR.null][_items JR.null][_product JR.null][_weightFloat JR.null][_itemArray JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _itemsAndNumberInBasket (JR.send this jm_getItems_0))
        (set! _totalWeight (Money.jnew_0))
        (when (> (JR.send _itemsAndNumberInBasket jm_size_0) 0)
            (begin
            (set! _items (JR.send _itemsAndNumberInBasket jm_keySet_0))
            (set! _product JR.null)
            (set! _weightFloat JR.null)
            (set! _itemArray (JR.send _items jm_toArray_0))
            (set! _size (JR.length _itemArray))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _product (JR.copyString (vector-ref _itemArray _index)))
                (set! _weightFloat (JR.send (InventoryEntity.jnew_0) jm_getWeight_1 _product))
                (set! _weightFloat (JR.i32 (* (JR.toDouble (JR.send this jm_getNumberOf_1 _product)) (JR.toDouble _weightFloat))))
                (JR.send _totalWeight jm_add_1 (JR.str _weightFloat)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
        (jreturn (JR.send _totalWeight jm_toString_0)))))
    (define/public (jm_getNumberOfItems_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_items this) jm_size_0)))))
    (define/public (jm_getIds_0)
    (let ([_set JR.null])
      (let/ec jreturn
        (set! _set (JR.send (JR.get-field f_items this) jm_keySet_0))
        (jreturn _set))))
    (define/public (jm_getItems_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_items this)))))
    (define/public (jm_getNumberOf_1 _product)
    (let ([_numStr JR.null])
      (let/ec jreturn
        (set! _numStr (JR.send (JR.get-field f_items this) jm_get_1 _product))
        (jreturn (Integer.jm_valueOf_1 _numStr)))))
    (define/public (jm_getSubTotal_0)
    (let ([_itemsAndNumberInBasket JR.null][_subTotal JR.null][_items JR.null][_inventoryEntityFactory JR.null][_inventoryEntity JR.null][_itemArray JR.null][_size JR.null][_product JR.null][_itemInterface JR.null][_productTotal JR.null][_index JR.null])
      (let/ec jreturn
        (set! _itemsAndNumberInBasket (JR.send this jm_getItems_0))
        (set! _subTotal (Money.jnew_0))
        (when (> (JR.send _itemsAndNumberInBasket jm_size_0) 0)
            (begin
            (set! _items (JR.send _itemsAndNumberInBasket jm_keySet_0))
            (set! _inventoryEntityFactory (InventoryEntityFactory.jm_getInstance_0))
            (set! _inventoryEntity (JR.send _inventoryEntityFactory jm_getInventoryEntityInstance_0))
            (set! _itemArray (JR.send _items jm_toArray_0))
            (set! _size (JR.length _itemArray))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _product (JR.copyString (vector-ref _itemArray _index)))
                (set! _itemInterface (JR.send _inventoryEntity jm_getItem_1 _product))
                (set! _productTotal (JR.send _itemInterface jm_getPrice_0))
                (JR.send _productTotal jm_multiply_1 (JR.i32 (JR.toIntegral (JR.send this jm_getNumberOf_1 _product))))
                (JR.send _subTotal jm_add_1 (JR.send _productTotal jm_toString_0)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
        (jreturn _subTotal))))))
(define (Basket.jclassValue) Basket%)
(JR.registerType "Basket" Basket%)

(define (Basket.jinit_0 this)
    (set-field! f_items this (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
    (let ()
      (let/ec jreturn (void))))
(define (Basket.jnew_0)
  (define this (new Basket% [jclass "Basket"]))
  (Basket.jinit_0 this)
  this)



