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
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define StoreFrontStatisticsData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.modules.storefront.statistics.StoreFrontStatisticsData")
    (field [f_NAME JR.null])))
(define (StoreFrontStatisticsData.jclassValue) StoreFrontStatisticsData%)
(JR.registerType "StoreFrontStatisticsData" StoreFrontStatisticsData%)

(define StoreFrontStatisticsData.jcell_instance 'jnone)
(define (StoreFrontStatisticsData.jstatic_instance)
  (when (eq? StoreFrontStatisticsData.jcell_instance 'jnone) (set! StoreFrontStatisticsData.jcell_instance (StoreFrontStatisticsData.jnew_0)))
  StoreFrontStatisticsData.jcell_instance)
(define (StoreFrontStatisticsData.jsetstatic_instance value) (set! StoreFrontStatisticsData.jcell_instance value))

(define (StoreFrontStatisticsData.jinit_0 this)
    (set-field! f_NAME this "STOREFRONT_STATISTICS_NAME")
    (let ()
      (let/ec jreturn (void))))
(define (StoreFrontStatisticsData.jnew_0)
  (define this (new StoreFrontStatisticsData% [jclass "StoreFrontStatisticsData"]))
  (StoreFrontStatisticsData.jinit_0 this)
  this)

(define (StoreFrontStatisticsData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (StoreFrontStatisticsData.jstatic_instance)))))



