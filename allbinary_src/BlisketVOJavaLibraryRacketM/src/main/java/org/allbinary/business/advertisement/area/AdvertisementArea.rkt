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
;; package org.allbinary.business.advertisement.area

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashMap.rkt"
  "./AdvertisementAreaInterface.rkt")
(lazy-require ["../../../../../org/allbinary/business/advertisement/campaign/AdvertisementCampaignData.rkt" (AdvertisementCampaignData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_1)])
(lazy-require ["./AdvertisementAreaData.rkt" (AdvertisementAreaData.jm_getInstance_0)])
(lazy-require ["./AdvertisementAreaConstraints.rkt" (AdvertisementAreaConstraints.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "./AdvertisementAreaInterface.rkt"))

(define AdvertisementArea%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.area.AdvertisementArea")
    (field [f_name JR.null])
    (field [f_storeName JR.null])
    (field [f_description JR.null])
    (field [f_advertisementAreaConstraintsInterface JR.null])
    (field [f_campaign JR.null])
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_getStoreName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_storeName this)))))
    (define/public (jm_getDescription_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_description this)))))
    (define/public (jm_getConstraints_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_advertisementAreaConstraintsInterface this)))))
    (define/public (jm_getCampaign_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_campaign this)))))
    (define/public (jm_setName_1 _name)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name))))
    (define/public (jm_setStoreName_1 _storeName)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_storeName this _storeName))))
    (define/public (jm_setDescription_1 _description)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_description this _description))))
    (define/public (jm_setConstraints_1 _advertisementConstraintsInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_advertisementAreaConstraintsInterface this (JR.get-field f_advertisementAreaConstraintsInterface this)))))
    (define/public (jm_setCampaign_1 _campaign)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_campaign this _campaign))))))
(define (AdvertisementArea.jclassValue) AdvertisementArea%)
(JR.registerType "AdvertisementArea" AdvertisementArea%)

(define (AdvertisementArea.jinit_1 this _hashMap)
    
    
    
    
    
    (let ([_constraintsDomString JR.null][_document JR.null])
      (let/ec jreturn
        (JR.set-field! f_name this (JR.send _hashMap jm_get_1 (JR.get-field f_NAME (AdvertisementAreaData.jm_getInstance_0))))
        (JR.set-field! f_storeName this (JR.send _hashMap jm_get_1 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))))
        (JR.set-field! f_description this (JR.send _hashMap jm_get_1 (JR.get-field f_DESCRIPTION (AdvertisementAreaData.jm_getInstance_0))))
        (set! _constraintsDomString (JR.send _hashMap jm_get_1 (JR.get-field f_CONSTRAINTS (AdvertisementAreaData.jm_getInstance_0))))
        (set! _document (DomDocumentHelper.jm_create_1 _constraintsDomString))
        (JR.set-field! f_advertisementAreaConstraintsInterface this (AdvertisementAreaConstraints.jnew_1 _document))
        (JR.set-field! f_campaign this (JR.send _hashMap jm_get_1 (JR.get-field f_NAME (AdvertisementCampaignData.jm_getInstance_0)))))))
(define (AdvertisementArea.jnew_1 _hashMap)
  (define this (new AdvertisementArea% [jclass "AdvertisementArea"]))
  (AdvertisementArea.jinit_1 this _hashMap)
  this)



