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
;; package org.allbinary.business.context.modules.storefront.statistics.orders.history

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../../java/lang/Long.rkt"
  "./StoreFrontOrdersHistoryStatisticsInterface.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/business/user/commerce/money/Money.rkt" (Money.jnew_0)])
(lazy-require ["../../../../../../../../../org/allbinary/data/tables/user/commerce/inventory/order/OrderHistoryEntityFactory.rkt" (OrderHistoryEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["./StoreFrontOrdersHistoryStatisticsData.rkt" (StoreFrontOrdersHistoryStatisticsData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./StoreFrontOrdersHistoryStatisticsInterface.rkt"))

(define StoreFrontOrdersHistoryStatistics%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatistics")
    (field [f_numberOfOrdersLong JR.null])
    (field [f_subTotalMoney JR.null])
    (field [f_shippingCostMoney JR.null])
    (field [f_taxesMoney JR.null])
    (field [f_totalMoney JR.null])
    (define/public (jm_getNumberOfOrders_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_numberOfOrdersLong this)))))
    (define/public (jm_getSubTotal_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_subTotalMoney this)))))
    (define/public (jm_getShippingCost_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_shippingCostMoney this)))))
    (define/public (jm_getTaxes_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_taxesMoney this)))))
    (define/public (jm_getTotal_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_totalMoney this)))))
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null][_storeFrontOrdersHistoryStatisticsData JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (set! _storeFrontOrdersHistoryStatisticsData (StoreFrontOrdersHistoryStatisticsData.jm_getInstance_0))
        (JR.send _hashMap jm_put_2 (JR.get-field f_NUMBEROFORDERS _storeFrontOrdersHistoryStatisticsData) (JR.str (JR.send this jm_getNumberOfOrders_0)))
        (JR.send _hashMap jm_put_2 (JR.get-field f_SUBTOTAL _storeFrontOrdersHistoryStatisticsData) (JR.send (JR.send this jm_getSubTotal_0) jm_toString_0))
        (JR.send _hashMap jm_put_2 (JR.get-field f_SHIPPINGCOST _storeFrontOrdersHistoryStatisticsData) (JR.send (JR.send this jm_getShippingCost_0) jm_toString_0))
        (JR.send _hashMap jm_put_2 (JR.get-field f_TAXES _storeFrontOrdersHistoryStatisticsData) (JR.send (JR.send this jm_getTaxes_0) jm_toString_0))
        (JR.send _hashMap jm_put_2 (JR.get-field f_TOTAL _storeFrontOrdersHistoryStatisticsData) (JR.send (JR.send this jm_getTotal_0) jm_toString_0))
        (jreturn _hashMap))))
    (define/public (jm_toVector_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))))
(define (StoreFrontOrdersHistoryStatistics.jclassValue) StoreFrontOrdersHistoryStatistics%)
(JR.registerType "StoreFrontOrdersHistoryStatistics" StoreFrontOrdersHistoryStatistics%)

(define (StoreFrontOrdersHistoryStatistics.jinit_1 this _storeFrontInterface)
    
    
    
    
    
    (let ([_orderHistoryEntityInterface JR.null][_orderHistoryInterfaceVector JR.null][_numberOfOrders JR.null][_orderHistoryInterface JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (JR.set-field! f_subTotalMoney this (Money.jnew_0))
        (JR.set-field! f_shippingCostMoney this (Money.jnew_0))
        (JR.set-field! f_taxesMoney this (Money.jnew_0))
        (JR.set-field! f_totalMoney this (Money.jnew_0))
        (set! _orderHistoryEntityInterface (OrderHistoryEntityFactory.jm_getInstance_0))
        (set! _orderHistoryInterfaceVector (JR.send _orderHistoryEntityInterface jm_getStoreOrders_1 _storeFrontInterface))
        (set! _numberOfOrders 0)
        (set! _orderHistoryInterface JR.null)
        (set! _size (JR.send _orderHistoryInterfaceVector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _orderHistoryInterface (JR.send _orderHistoryInterfaceVector jm_get_1 _index))
            (set! _numberOfOrders (JR.i64 (+ _numberOfOrders 1)))
            (JR.send (JR.get-field f_subTotalMoney this) jm_add_1 (JR.send _orderHistoryInterface jm_getSubTotal_0))
            (JR.send (JR.get-field f_shippingCostMoney this) jm_add_1 (JR.send _orderHistoryInterface jm_getShippingCost_0))
            (JR.send (JR.get-field f_taxesMoney this) jm_add_1 (JR.send _orderHistoryInterface jm_getTaxes_0))
            (JR.send (JR.get-field f_totalMoney this) jm_add_1 (JR.send _orderHistoryInterface jm_getTotal_0)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.set-field! f_numberOfOrdersLong this _numberOfOrders))))
(define (StoreFrontOrdersHistoryStatistics.jnew_1 _storeFrontInterface)
  (define this (new StoreFrontOrdersHistoryStatistics% [jclass "StoreFrontOrdersHistoryStatistics"]))
  (StoreFrontOrdersHistoryStatistics.jinit_1 this _storeFrontInterface)
  this)



