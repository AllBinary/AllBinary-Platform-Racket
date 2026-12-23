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
  "../../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define StoreFrontOrdersHistoryStatisticsData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsData")
    (field [f_NAME JR.null])
    (field [f_NUMBEROFORDERS JR.null])
    (field [f_SUBTOTAL JR.null])
    (field [f_SHIPPINGCOST JR.null])
    (field [f_TAXES JR.null])
    (field [f_TOTAL JR.null])))
(define (StoreFrontOrdersHistoryStatisticsData.jclassValue) StoreFrontOrdersHistoryStatisticsData%)
(JR.registerType "StoreFrontOrdersHistoryStatisticsData" StoreFrontOrdersHistoryStatisticsData%)

(define StoreFrontOrdersHistoryStatisticsData.jcell_instance 'jnone)
(define (StoreFrontOrdersHistoryStatisticsData.jstatic_instance)
  (when (eq? StoreFrontOrdersHistoryStatisticsData.jcell_instance 'jnone) (set! StoreFrontOrdersHistoryStatisticsData.jcell_instance (StoreFrontOrdersHistoryStatisticsData.jnew_0)))
  StoreFrontOrdersHistoryStatisticsData.jcell_instance)
(define (StoreFrontOrdersHistoryStatisticsData.jsetstatic_instance value) (set! StoreFrontOrdersHistoryStatisticsData.jcell_instance value))

(define (StoreFrontOrdersHistoryStatisticsData.jinit_0 this)
    (set-field! f_NAME this "STOREFRONT_ORDERS_HISTORY_STATISTICS_NAME")
    (set-field! f_NUMBEROFORDERS this "STOREFRONT_ORDERS_HISTORY_STATISTICS_NUMBER_OF_ORDERS")
    (set-field! f_SUBTOTAL this "STOREFRONT_ORDERS_HISTORY_STATISTICS_SUBTOTAL")
    (set-field! f_SHIPPINGCOST this "STOREFRONT_ORDERS_HISTORY_STATISTICS_SHIPPINGCOST")
    (set-field! f_TAXES this "STOREFRONT_ORDERS_HISTORY_STATISTICS_TAXES")
    (set-field! f_TOTAL this "STOREFRONT_ORDERS_HISTORY_STATISTICS_TOTAL")
    (let ()
      (let/ec jreturn (void))))
(define (StoreFrontOrdersHistoryStatisticsData.jnew_0)
  (define this (new StoreFrontOrdersHistoryStatisticsData% [jclass "StoreFrontOrdersHistoryStatisticsData"]))
  (StoreFrontOrdersHistoryStatisticsData.jinit_0 this)
  this)

(define (StoreFrontOrdersHistoryStatisticsData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (StoreFrontOrdersHistoryStatisticsData.jstatic_instance)))))



