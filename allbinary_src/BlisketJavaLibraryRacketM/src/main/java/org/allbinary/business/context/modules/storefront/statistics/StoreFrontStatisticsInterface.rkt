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

(define StoreFrontStatisticsInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.modules.storefront.statistics.StoreFrontStatisticsInterface")
    (define/public (jm_getAdvertisements_0)
      (raise (JR.newException "AbstractMethodError" "getAdvertisements")))
    (define/public (jm_getUsers_0)
      (raise (JR.newException "AbstractMethodError" "getUsers")))
    (define/public (jm_getInventory_0)
      (raise (JR.newException "AbstractMethodError" "getInventory")))
    (define/public (jm_getOrders_0)
      (raise (JR.newException "AbstractMethodError" "getOrders")))))
(define (StoreFrontStatisticsInterface.jclassValue) StoreFrontStatisticsInterface%)
(JR.registerType "StoreFrontStatisticsInterface" StoreFrontStatisticsInterface%)

(define (StoreFrontStatisticsInterface.jinit_0 this)
  (void))
(define (StoreFrontStatisticsInterface.jnew_0)
  (define this (new StoreFrontStatisticsInterface% [jclass "StoreFrontStatisticsInterface"]))
  (StoreFrontStatisticsInterface.jinit_0 this)
  this)



