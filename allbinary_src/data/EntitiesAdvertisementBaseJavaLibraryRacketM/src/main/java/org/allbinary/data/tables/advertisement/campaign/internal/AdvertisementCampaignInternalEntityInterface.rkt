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
;; package org.allbinary.data.tables.advertisement.campaign.internal

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../org/allbinary/data/tables/BasicDataTableInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/data/tables/BasicDataTableInterface.rkt"))

(define AdvertisementCampaignInternalEntityInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.advertisement.campaign.internal.AdvertisementCampaignInternalEntityInterface")
    (define/public (jm_delete_1 _value)
      (raise (JR.newException "AbstractMethodError" "delete")))
    (define/public (jm_insert_1 _values)
      (raise (JR.newException "AbstractMethodError" "insert")))
    (define/public (jm_update_1 _updatedValues)
      (raise (JR.newException "AbstractMethodError" "update")))))
(define (AdvertisementCampaignInternalEntityInterface.jclassValue) AdvertisementCampaignInternalEntityInterface%)
(JR.registerType "AdvertisementCampaignInternalEntityInterface" AdvertisementCampaignInternalEntityInterface%)

(define (AdvertisementCampaignInternalEntityInterface.jinit_0 this)
  (void))
(define (AdvertisementCampaignInternalEntityInterface.jnew_0)
  (define this (new AdvertisementCampaignInternalEntityInterface% [jclass "AdvertisementCampaignInternalEntityInterface"]))
  (AdvertisementCampaignInternalEntityInterface.jinit_0 this)
  this)



