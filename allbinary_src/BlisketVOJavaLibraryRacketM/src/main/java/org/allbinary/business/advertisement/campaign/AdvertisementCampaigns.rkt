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
  "./AdvertisementCampaignsInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./AdvertisementCampaignsInterface.rkt"))

(define AdvertisementCampaigns%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.campaign.AdvertisementCampaigns")
    (field [f_advertisementsVector JR.null])
    (define/public (jm_add_1 _advertisementInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_advertisementsVector this) jm_add_1 _advertisementInterface))))
    (define/public (jm_get_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_advertisementsVector this) jm_get_1 _index)))))
    (define/public (jm_size_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_advertisementsVector this) jm_size_0)))))
    (define/public (jm_isEnabled_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/public (jm_search_1 _advertisementSearchInterface)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))))
(define (AdvertisementCampaigns.jclassValue) AdvertisementCampaigns%)
(JR.registerType "AdvertisementCampaigns" AdvertisementCampaigns%)

(define (AdvertisementCampaigns.jinit_1 this _vector)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_advertisementsVector this (JR.get-field f_advertisementsVector this)))))
(define (AdvertisementCampaigns.jnew_1 _vector)
  (define this (new AdvertisementCampaigns% [jclass "AdvertisementCampaigns"]))
  (AdvertisementCampaigns.jinit_1 this _vector)
  this)



