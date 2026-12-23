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

(define AdvertisementCampaignInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.campaign.AdvertisementCampaignInterface")
    (define/public (jm_getName_0)
      (raise (JR.newException "AbstractMethodError" "getName")))
    (define/public (jm_getComponent_0)
      (raise (JR.newException "AbstractMethodError" "getComponent")))
    (define/public (jm_setName_1 _name)
      (raise (JR.newException "AbstractMethodError" "setName")))
    (define/public (jm_setComponentName_1 _name)
      (raise (JR.newException "AbstractMethodError" "setComponentName")))
    (define/public (jm_search_1 _advertisementSearchInterface)
      (raise (JR.newException "AbstractMethodError" "search")))))
(define (AdvertisementCampaignInterface.jclassValue) AdvertisementCampaignInterface%)
(JR.registerType "AdvertisementCampaignInterface" AdvertisementCampaignInterface%)

(define (AdvertisementCampaignInterface.jinit_0 this)
  (void))
(define (AdvertisementCampaignInterface.jnew_0)
  (define this (new AdvertisementCampaignInterface% [jclass "AdvertisementCampaignInterface"]))
  (AdvertisementCampaignInterface.jinit_0 this)
  this)



