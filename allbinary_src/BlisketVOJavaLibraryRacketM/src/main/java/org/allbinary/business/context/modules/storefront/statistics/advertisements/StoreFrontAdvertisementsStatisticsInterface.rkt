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
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../org/allbinary/data/tables/TableMappingInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/data/tables/TableMappingInterface.rkt"))

(define StoreFrontAdvertisementsStatisticsInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsInterface")))
(define (StoreFrontAdvertisementsStatisticsInterface.jclassValue) StoreFrontAdvertisementsStatisticsInterface%)
(JR.registerType "StoreFrontAdvertisementsStatisticsInterface" StoreFrontAdvertisementsStatisticsInterface%)

(define (StoreFrontAdvertisementsStatisticsInterface.jinit_0 this)
  (void))
(define (StoreFrontAdvertisementsStatisticsInterface.jnew_0)
  (define this (new StoreFrontAdvertisementsStatisticsInterface% [jclass "StoreFrontAdvertisementsStatisticsInterface"]))
  (StoreFrontAdvertisementsStatisticsInterface.jinit_0 this)
  this)



