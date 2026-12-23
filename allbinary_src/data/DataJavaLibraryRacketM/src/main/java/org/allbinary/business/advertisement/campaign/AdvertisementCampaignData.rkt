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

(define AdvertisementCampaignData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.campaign.AdvertisementCampaignData")
    (field [f_NAME JR.null])
    (field [f_DESCRIPTION JR.null])
    (field [f_CONFIG JR.null])))
(define (AdvertisementCampaignData.jclassValue) AdvertisementCampaignData%)
(JR.registerType "AdvertisementCampaignData" AdvertisementCampaignData%)

(define AdvertisementCampaignData.jcell_instance 'jnone)
(define (AdvertisementCampaignData.jstatic_instance)
  (when (eq? AdvertisementCampaignData.jcell_instance 'jnone) (set! AdvertisementCampaignData.jcell_instance (AdvertisementCampaignData.jnew_0)))
  AdvertisementCampaignData.jcell_instance)
(define (AdvertisementCampaignData.jsetstatic_instance value) (set! AdvertisementCampaignData.jcell_instance value))

(define (AdvertisementCampaignData.jinit_0 this)
    (set-field! f_NAME this "ADVERTISEMENTCAMPAIGN_NAME")
    (set-field! f_DESCRIPTION this "ADVERTISEMENTCAMPAIGN_DESCRIPTION")
    (set-field! f_CONFIG this "ADVERTISEMENTCAMPAIGN_CONFIG")
    (let ()
      (let/ec jreturn (void))))
(define (AdvertisementCampaignData.jnew_0)
  (define this (new AdvertisementCampaignData% [jclass "AdvertisementCampaignData"]))
  (AdvertisementCampaignData.jinit_0 this)
  this)

(define (AdvertisementCampaignData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AdvertisementCampaignData.jstatic_instance)))))



