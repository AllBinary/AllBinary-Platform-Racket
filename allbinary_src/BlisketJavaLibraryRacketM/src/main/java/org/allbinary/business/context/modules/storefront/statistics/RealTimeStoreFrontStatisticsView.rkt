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
  "../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/business/context/modules/storefront/statistics/advertisements/StoreFrontAdvertisementsStatisticsView.rkt" (StoreFrontAdvertisementsStatisticsView.jnew_1)])
(lazy-require ["../../../../../../../org/allbinary/business/context/modules/storefront/statistics/inventory/StoreFrontInventoryStatisticsView.rkt" (StoreFrontInventoryStatisticsView.jnew_1)])
(lazy-require ["../../../../../../../org/allbinary/business/context/modules/storefront/statistics/orders/history/StoreFrontOrdersHistoryStatisticsView.rkt" (StoreFrontOrdersHistoryStatisticsView.jnew_1)])
(lazy-require ["../../../../../../../org/allbinary/business/context/modules/storefront/statistics/users/StoreFrontUsersStatisticsView.rkt" (StoreFrontUsersStatisticsView.jnew_1)])
(lazy-require ["../../../../../../../org/allbinary/business/user/role/UserRoleFactory.rkt" (UserRoleFactory.jm_getInstance_0)])
(lazy-require ["./StoreFrontStatisticsData.rkt" (StoreFrontStatisticsData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define RealTimeStoreFrontStatisticsView%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.modules.storefront.statistics.RealTimeStoreFrontStatisticsView")
    (field [f_storeFrontStatisticsInterface JR.null])
    (field [f_userRole JR.null])
    (define/public (jm_toXmlNode_1 _document)
    (let ([_node JR.null][_storeFrontAdvertisementsStatisticsInterface JR.null][_storeFrontAdvertisementsStatisticsDomNodeInterface JR.null][_storeFrontInventoryStatisticsInterface JR.null][_storeFrontInventoryStatisticsDomNodeInterface JR.null][_storeFrontOrdersHistoryStatisticsInterface JR.null][_storeFrontOrdersHistoryStatisticsDomNodeInterface JR.null][_storeFrontUsersStatisticsInterface JR.null][_storeFrontUsersStatisticsDomNodeInterface JR.null])
      (let/ec jreturn
        (set! _node (JR.send _document jm_createElement_1 (JR.get-field f_NAME (StoreFrontStatisticsData.jm_getInstance_0))))
        (set! _storeFrontAdvertisementsStatisticsInterface (JR.send (JR.get-field f_storeFrontStatisticsInterface this) jm_getAdvertisements_0))
        (set! _storeFrontAdvertisementsStatisticsDomNodeInterface (StoreFrontAdvertisementsStatisticsView.jnew_1 _storeFrontAdvertisementsStatisticsInterface))
        (JR.send _node jm_appendChild_1 (JR.send _storeFrontAdvertisementsStatisticsDomNodeInterface jm_toXmlNode_1 _document))
        (set! _storeFrontInventoryStatisticsInterface (JR.send (JR.get-field f_storeFrontStatisticsInterface this) jm_getInventory_0))
        (set! _storeFrontInventoryStatisticsDomNodeInterface (StoreFrontInventoryStatisticsView.jnew_1 _storeFrontInventoryStatisticsInterface))
        (JR.send _node jm_appendChild_1 (JR.send _storeFrontInventoryStatisticsDomNodeInterface jm_toXmlNode_1 _document))
        (set! _storeFrontOrdersHistoryStatisticsInterface (JR.send (JR.get-field f_storeFrontStatisticsInterface this) jm_getOrders_0))
        (set! _storeFrontOrdersHistoryStatisticsDomNodeInterface (StoreFrontOrdersHistoryStatisticsView.jnew_1 _storeFrontOrdersHistoryStatisticsInterface))
        (JR.send _node jm_appendChild_1 (JR.send _storeFrontOrdersHistoryStatisticsDomNodeInterface jm_toXmlNode_1 _document))
        (when (eq? (JR.get-field f_userRole this) (JR.get-field f_ADMINISTRATOR (UserRoleFactory.jm_getInstance_0)))
            (begin
            (set! _storeFrontUsersStatisticsInterface (JR.send (JR.get-field f_storeFrontStatisticsInterface this) jm_getUsers_0))
            (set! _storeFrontUsersStatisticsDomNodeInterface (StoreFrontUsersStatisticsView.jnew_1 _storeFrontUsersStatisticsInterface))
            (JR.send _node jm_appendChild_1 (JR.send _storeFrontUsersStatisticsDomNodeInterface jm_toXmlNode_1 _document))))
        (jreturn _node))))))
(define (RealTimeStoreFrontStatisticsView.jclassValue) RealTimeStoreFrontStatisticsView%)
(JR.registerType "RealTimeStoreFrontStatisticsView" RealTimeStoreFrontStatisticsView%)

(define (RealTimeStoreFrontStatisticsView.jinit_2 this _storeFrontStatisticsInterface _userRole)
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_storeFrontStatisticsInterface this _storeFrontStatisticsInterface)
        (JR.set-field! f_userRole this _userRole))))
(define (RealTimeStoreFrontStatisticsView.jnew_2 _storeFrontStatisticsInterface _userRole)
  (define this (new RealTimeStoreFrontStatisticsView% [jclass "RealTimeStoreFrontStatisticsView"]))
  (RealTimeStoreFrontStatisticsView.jinit_2 this _storeFrontStatisticsInterface _userRole)
  this)



