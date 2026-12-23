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
  "../../../../../../../../../org/allbinary/data/tables/TableMappingInterface.rkt"
  "../../../../../../../../../java/lang/Long.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../../org/allbinary/data/tables/TableMappingInterface.rkt"))

(define StoreFrontOrdersHistoryStatisticsInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsInterface")
    (define/public (jm_getNumberOfOrders_0)
      (raise (JR.newException "AbstractMethodError" "getNumberOfOrders")))
    (define/public (jm_getSubTotal_0)
      (raise (JR.newException "AbstractMethodError" "getSubTotal")))
    (define/public (jm_getShippingCost_0)
      (raise (JR.newException "AbstractMethodError" "getShippingCost")))
    (define/public (jm_getTaxes_0)
      (raise (JR.newException "AbstractMethodError" "getTaxes")))
    (define/public (jm_getTotal_0)
      (raise (JR.newException "AbstractMethodError" "getTotal")))))
(define (StoreFrontOrdersHistoryStatisticsInterface.jclassValue) StoreFrontOrdersHistoryStatisticsInterface%)
(JR.registerType "StoreFrontOrdersHistoryStatisticsInterface" StoreFrontOrdersHistoryStatisticsInterface%)

(define (StoreFrontOrdersHistoryStatisticsInterface.jinit_0 this)
  (void))
(define (StoreFrontOrdersHistoryStatisticsInterface.jnew_0)
  (define this (new StoreFrontOrdersHistoryStatisticsInterface% [jclass "StoreFrontOrdersHistoryStatisticsInterface"]))
  (StoreFrontOrdersHistoryStatisticsInterface.jinit_0 this)
  this)



