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
;; package org.allbinary.business.advertisement.campaign

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define AdvertisementCampaignsInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.campaign.AdvertisementCampaignsInterface")
    (define/public (jm_add_1 _advertisementInterface)
      (raise (JR.newException "AbstractMethodError" "add")))
    (define/public (jm_get_1 _index)
      (raise (JR.newException "AbstractMethodError" "get")))
    (define/public (jm_size_0)
      (raise (JR.newException "AbstractMethodError" "size")))
    (define/public (jm_isEnabled_0)
      (raise (JR.newException "AbstractMethodError" "isEnabled")))))
(define (AdvertisementCampaignsInterface.jclassValue) AdvertisementCampaignsInterface%)
(JR.registerType "AdvertisementCampaignsInterface" AdvertisementCampaignsInterface%)

(define (AdvertisementCampaignsInterface.jinit_0 this)
  (void))
(define (AdvertisementCampaignsInterface.jnew_0)
  (define this (new AdvertisementCampaignsInterface% [jclass "AdvertisementCampaignsInterface"]))
  (AdvertisementCampaignsInterface.jinit_0 this)
  this)



