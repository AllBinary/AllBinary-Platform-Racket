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
;; package org.allbinary.business.context.modules.storefront.statistics.inventory

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../java/lang/Integer.rkt"
  "../../../../../../../../java/lang/Long.rkt"
  "./StoreFrontInventoryStatisticsInterface.rkt")
(lazy-require ["../../../../../../../../org/allbinary/business/user/commerce/money/Money.rkt" (Money.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntityFactory.rkt" (InventoryEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["./StoreFrontInventoryStatisticsData.rkt" (StoreFrontInventoryStatisticsData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./StoreFrontInventoryStatisticsInterface.rkt"))

(define StoreFrontInventoryStatistics%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatistics")
    (field [f_totalNumberOfItems 0])
    (field [f_totalInventorySaleValueMoney JR.null])
    (define/public (jm_getNumber_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_totalNumberOfItems this)))))
    (define/public (jm_getTotal_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_totalInventorySaleValueMoney this)))))
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (JR.get-field f_NUMBEROFITEMS (StoreFrontInventoryStatisticsData.jm_getInstance_0)) (JR.str (JR.send this jm_getNumber_0)))
        (JR.send _hashMap jm_put_2 (JR.get-field f_TOTALVALUE (StoreFrontInventoryStatisticsData.jm_getInstance_0)) (JR.send (JR.send this jm_getTotal_0) jm_toString_0))
        (jreturn _hashMap))))
    (define/public (jm_toVector_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))))
(define (StoreFrontInventoryStatistics.jclassValue) StoreFrontInventoryStatistics%)
(JR.registerType "StoreFrontInventoryStatistics" StoreFrontInventoryStatistics%)

(define (StoreFrontInventoryStatistics.jinit_1 this _storeFrontInterface)
    
    
    (let ([_inventoryEntityInterface JR.null][_itemVector JR.null][_size JR.null][_itemInterface JR.null][_numberInStock JR.null][_itemPriceMoney JR.null][_index JR.null])
      (let/ec jreturn
        (JR.set-field! f_totalInventorySaleValueMoney this (Money.jnew_0))
        (set! _inventoryEntityInterface (JR.send (InventoryEntityFactory.jm_getInstance_0) jm_getInventoryEntityInstance_0))
        (set! _itemVector (JR.send _inventoryEntityInterface jm_getItems_1 _storeFrontInterface))
        (set! _size (JR.send _itemVector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _itemInterface (JR.send _itemVector jm_get_1 _index))
            (set! _numberInStock (JR.valueCall (Integer.jm_valueOf_1 (JR.send _itemInterface jm_getNumber_0)) 'jm_intValue_0))
            (JR.set-field! f_totalNumberOfItems this (JR.i64 (+ (JR.get-field f_totalNumberOfItems this) _numberInStock)))
            (set! _itemPriceMoney (JR.send _itemInterface jm_getPrice_0))
            (JR.send _itemPriceMoney jm_multiply_1 _numberInStock)
            (JR.send (JR.get-field f_totalInventorySaleValueMoney this) jm_add_1 (JR.send _itemPriceMoney jm_toString_0)))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
(define (StoreFrontInventoryStatistics.jnew_1 _storeFrontInterface)
  (define this (new StoreFrontInventoryStatistics% [jclass "StoreFrontInventoryStatistics"]))
  (StoreFrontInventoryStatistics.jinit_1 this _storeFrontInterface)
  this)



