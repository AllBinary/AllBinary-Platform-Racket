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
  "../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define StoreFrontInventoryStatisticsData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsData")
    (field [f_NAME JR.null])
    (field [f_NUMBEROFITEMS JR.null])
    (field [f_TOTALVALUE JR.null])))
(define (StoreFrontInventoryStatisticsData.jclassValue) StoreFrontInventoryStatisticsData%)
(JR.registerType "StoreFrontInventoryStatisticsData" StoreFrontInventoryStatisticsData%)

(define StoreFrontInventoryStatisticsData.jcell_instance 'jnone)
(define (StoreFrontInventoryStatisticsData.jstatic_instance)
  (when (eq? StoreFrontInventoryStatisticsData.jcell_instance 'jnone) (set! StoreFrontInventoryStatisticsData.jcell_instance (StoreFrontInventoryStatisticsData.jnew_0)))
  StoreFrontInventoryStatisticsData.jcell_instance)
(define (StoreFrontInventoryStatisticsData.jsetstatic_instance value) (set! StoreFrontInventoryStatisticsData.jcell_instance value))

(define (StoreFrontInventoryStatisticsData.jinit_0 this)
    (set-field! f_NAME this "STOREFRONT_INVENTORY_STATISTICS_NAME")
    (set-field! f_NUMBEROFITEMS this "STOREFRONT_INVENTORY_STATISTICS_NUMBER_OF_ITEMS")
    (set-field! f_TOTALVALUE this "STOREFRONT_INVENTORY_STATISTICS_TOTAL_VALUE")
    (let ()
      (let/ec jreturn (void))))
(define (StoreFrontInventoryStatisticsData.jnew_0)
  (define this (new StoreFrontInventoryStatisticsData% [jclass "StoreFrontInventoryStatisticsData"]))
  (StoreFrontInventoryStatisticsData.jinit_0 this)
  this)

(define (StoreFrontInventoryStatisticsData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (StoreFrontInventoryStatisticsData.jstatic_instance)))))



