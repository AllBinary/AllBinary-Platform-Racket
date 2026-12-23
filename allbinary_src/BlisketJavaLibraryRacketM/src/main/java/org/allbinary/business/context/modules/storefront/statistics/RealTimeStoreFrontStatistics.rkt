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
;; package org.allbinary.business.context.modules.storefront.statistics

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "./StoreFrontStatisticsInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/business/context/modules/storefront/statistics/advertisements/StoreFrontAdvertisementsStatistics.rkt" (StoreFrontAdvertisementsStatistics.jnew_1)])
(lazy-require ["../../../../../../../org/allbinary/business/context/modules/storefront/statistics/inventory/StoreFrontInventoryStatistics.rkt" (StoreFrontInventoryStatistics.jnew_1)])
(lazy-require ["../../../../../../../org/allbinary/business/context/modules/storefront/statistics/orders/history/StoreFrontOrdersHistoryStatistics.rkt" (StoreFrontOrdersHistoryStatistics.jnew_1)])
(lazy-require ["../../../../../../../org/allbinary/business/context/modules/storefront/statistics/users/StoreFrontUsersStatistics.rkt" (StoreFrontUsersStatistics.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "./StoreFrontStatisticsInterface.rkt"))

(define RealTimeStoreFrontStatistics%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.modules.storefront.statistics.RealTimeStoreFrontStatistics")
    (field [f_storeFrontAdvertisementsStatisticsInterface JR.null])
    (field [f_storeFrontUsersStatisticsInterface JR.null])
    (field [f_storeFrontInventoryStatisticsInterface JR.null])
    (field [f_storeFrontOrderHistoryStatisticsInterface JR.null])
    (define/public (jm_getAdvertisements_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_storeFrontAdvertisementsStatisticsInterface this)))))
    (define/public (jm_getUsers_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_storeFrontUsersStatisticsInterface this)))))
    (define/public (jm_getInventory_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_storeFrontInventoryStatisticsInterface this)))))
    (define/public (jm_getOrders_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_storeFrontOrderHistoryStatisticsInterface this)))))))
(define (RealTimeStoreFrontStatistics.jclassValue) RealTimeStoreFrontStatistics%)
(JR.registerType "RealTimeStoreFrontStatistics" RealTimeStoreFrontStatistics%)

(define (RealTimeStoreFrontStatistics.jinit_1 this _storeFrontInterface)
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_storeFrontAdvertisementsStatisticsInterface this (StoreFrontAdvertisementsStatistics.jnew_1 _storeFrontInterface))
        (JR.set-field! f_storeFrontUsersStatisticsInterface this (StoreFrontUsersStatistics.jnew_1 _storeFrontInterface))
        (JR.set-field! f_storeFrontInventoryStatisticsInterface this (StoreFrontInventoryStatistics.jnew_1 _storeFrontInterface))
        (JR.set-field! f_storeFrontOrderHistoryStatisticsInterface this (StoreFrontOrdersHistoryStatistics.jnew_1 _storeFrontInterface)))))
(define (RealTimeStoreFrontStatistics.jnew_1 _storeFrontInterface)
  (define this (new RealTimeStoreFrontStatistics% [jclass "RealTimeStoreFrontStatistics"]))
  (RealTimeStoreFrontStatistics.jinit_1 this _storeFrontInterface)
  this)



