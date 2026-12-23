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
;; package org.allbinary.business.context.modules.storefront.statistics.orders

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define StoreFrontOrdersStatisticsData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.modules.storefront.statistics.orders.StoreFrontOrdersStatisticsData")
    (field [f_NAME JR.null])))
(define (StoreFrontOrdersStatisticsData.jclassValue) StoreFrontOrdersStatisticsData%)
(JR.registerType "StoreFrontOrdersStatisticsData" StoreFrontOrdersStatisticsData%)

(define StoreFrontOrdersStatisticsData.jcell_instance 'jnone)
(define (StoreFrontOrdersStatisticsData.jstatic_instance)
  (when (eq? StoreFrontOrdersStatisticsData.jcell_instance 'jnone) (set! StoreFrontOrdersStatisticsData.jcell_instance (StoreFrontOrdersStatisticsData.jnew_0)))
  StoreFrontOrdersStatisticsData.jcell_instance)
(define (StoreFrontOrdersStatisticsData.jsetstatic_instance value) (set! StoreFrontOrdersStatisticsData.jcell_instance value))

(define (StoreFrontOrdersStatisticsData.jinit_0 this)
    (set-field! f_NAME this "STOREFRONT_ORDERS_STATISTICS_NAME")
    (let ()
      (let/ec jreturn (void))))
(define (StoreFrontOrdersStatisticsData.jnew_0)
  (define this (new StoreFrontOrdersStatisticsData% [jclass "StoreFrontOrdersStatisticsData"]))
  (StoreFrontOrdersStatisticsData.jinit_0 this)
  this)

(define (StoreFrontOrdersStatisticsData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (StoreFrontOrdersStatisticsData.jstatic_instance)))))



