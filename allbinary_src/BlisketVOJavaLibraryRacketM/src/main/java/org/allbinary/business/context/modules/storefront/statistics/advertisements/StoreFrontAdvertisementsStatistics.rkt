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
  "../../../../../../../../java/util/HashMap.rkt"
  "./StoreFrontAdvertisementsStatisticsInterface.rkt")
(lazy-require ["../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./StoreFrontAdvertisementsStatisticsInterface.rkt"))

(define StoreFrontAdvertisementsStatistics%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatistics")
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (jreturn _hashMap))))
    (define/public (jm_toVector_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))))
(define (StoreFrontAdvertisementsStatistics.jclassValue) StoreFrontAdvertisementsStatistics%)
(JR.registerType "StoreFrontAdvertisementsStatistics" StoreFrontAdvertisementsStatistics%)

(define (StoreFrontAdvertisementsStatistics.jinit_1 this _storeFrontInterface)
    (let ()
      (let/ec jreturn (void))))
(define (StoreFrontAdvertisementsStatistics.jnew_1 _storeFrontInterface)
  (define this (new StoreFrontAdvertisementsStatistics% [jclass "StoreFrontAdvertisementsStatistics"]))
  (StoreFrontAdvertisementsStatistics.jinit_1 this _storeFrontInterface)
  this)



