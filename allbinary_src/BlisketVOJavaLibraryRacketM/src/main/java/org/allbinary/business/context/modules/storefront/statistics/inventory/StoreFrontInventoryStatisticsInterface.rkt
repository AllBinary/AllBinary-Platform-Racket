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
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../org/allbinary/data/tables/TableMappingInterface.rkt"
  "../../../../../../../../java/lang/Long.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/data/tables/TableMappingInterface.rkt"))

(define StoreFrontInventoryStatisticsInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsInterface")
    (define/public (jm_getNumber_0)
      (raise (JR.newException "AbstractMethodError" "getNumber")))
    (define/public (jm_getTotal_0)
      (raise (JR.newException "AbstractMethodError" "getTotal")))))
(define (StoreFrontInventoryStatisticsInterface.jclassValue) StoreFrontInventoryStatisticsInterface%)
(JR.registerType "StoreFrontInventoryStatisticsInterface" StoreFrontInventoryStatisticsInterface%)

(define (StoreFrontInventoryStatisticsInterface.jinit_0 this)
  (void))
(define (StoreFrontInventoryStatisticsInterface.jnew_0)
  (define this (new StoreFrontInventoryStatisticsInterface% [jclass "StoreFrontInventoryStatisticsInterface"]))
  (StoreFrontInventoryStatisticsInterface.jinit_0 this)
  this)



