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
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashMap.rkt"
  "./AdvertisementCampaignInterface.rkt")
(lazy-require ["../../../../../org/allbinary/business/DynamicObjectData.rkt" (DynamicObjectData.jstatic_NAME)])
(lazy-require ["./AdvertisementCampaignData.rkt" (AdvertisementCampaignData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./AdvertisementCampaignInterface.rkt"))

(define AdvertisementCampaign%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.campaign.AdvertisementCampaign")
    (field [f_hashMap JR.null])
    (define/public (jm_getComponent_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_hashMap this) jm_get_1 (JR.get-field f_NAME (AdvertisementCampaignData.jm_getInstance_0)))))))
    (define/public (jm_setComponentName_1 _name)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_hashMap this) jm_put_2 (DynamicObjectData.jstatic_NAME) _name))))
    (define/public (jm_setName_1 _name)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_hashMap this) jm_put_2 (JR.get-field f_NAME (AdvertisementCampaignData.jm_getInstance_0)) _name))))
    (define/public (jm_search_1 _advertisementSearchInterface)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))))
(define (AdvertisementCampaign.jclassValue) AdvertisementCampaign%)
(JR.registerType "AdvertisementCampaign" AdvertisementCampaign%)

(define (AdvertisementCampaign.jinit_1 this _hashMap)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_hashMap this _hashMap))))
(define (AdvertisementCampaign.jnew_1 _hashMap)
  (define this (new AdvertisementCampaign% [jclass "AdvertisementCampaign"]))
  (AdvertisementCampaign.jinit_1 this _hashMap)
  this)



