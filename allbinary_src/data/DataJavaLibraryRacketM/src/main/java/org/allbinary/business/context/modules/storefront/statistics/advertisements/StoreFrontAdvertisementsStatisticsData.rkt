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
;; package org.allbinary.business.context.modules.storefront.statistics.advertisements

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define StoreFrontAdvertisementsStatisticsData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsData")
    (field [f_NAME JR.null])))
(define (StoreFrontAdvertisementsStatisticsData.jclassValue) StoreFrontAdvertisementsStatisticsData%)
(JR.registerType "StoreFrontAdvertisementsStatisticsData" StoreFrontAdvertisementsStatisticsData%)

(define StoreFrontAdvertisementsStatisticsData.jcell_instance 'jnone)
(define (StoreFrontAdvertisementsStatisticsData.jstatic_instance)
  (when (eq? StoreFrontAdvertisementsStatisticsData.jcell_instance 'jnone) (set! StoreFrontAdvertisementsStatisticsData.jcell_instance (StoreFrontAdvertisementsStatisticsData.jnew_0)))
  StoreFrontAdvertisementsStatisticsData.jcell_instance)
(define (StoreFrontAdvertisementsStatisticsData.jsetstatic_instance value) (set! StoreFrontAdvertisementsStatisticsData.jcell_instance value))

(define (StoreFrontAdvertisementsStatisticsData.jinit_0 this)
    (set-field! f_NAME this "STOREFRONT_ADVERTISEMENTS_STATISTICS_NAME")
    (let ()
      (let/ec jreturn (void))))
(define (StoreFrontAdvertisementsStatisticsData.jnew_0)
  (define this (new StoreFrontAdvertisementsStatisticsData% [jclass "StoreFrontAdvertisementsStatisticsData"]))
  (StoreFrontAdvertisementsStatisticsData.jinit_0 this)
  this)

(define (StoreFrontAdvertisementsStatisticsData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (StoreFrontAdvertisementsStatisticsData.jstatic_instance)))))



