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
  "../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./AdvertisementCampaignInternalEntity.rkt" (AdvertisementCampaignInternalEntity.jnew_0)])
(provide (all-defined-out))

(define AdvertisementCampaignInternalEntityFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.advertisement.campaign.internal.AdvertisementCampaignInternalEntityFactory")))
(define (AdvertisementCampaignInternalEntityFactory.jclassValue) AdvertisementCampaignInternalEntityFactory%)
(JR.registerType "AdvertisementCampaignInternalEntityFactory" AdvertisementCampaignInternalEntityFactory%)

(define AdvertisementCampaignInternalEntityFactory.jcell_CLASSNAME 'jnone)
(define (AdvertisementCampaignInternalEntityFactory.jstatic_CLASSNAME)
  (when (eq? AdvertisementCampaignInternalEntityFactory.jcell_CLASSNAME 'jnone) (set! AdvertisementCampaignInternalEntityFactory.jcell_CLASSNAME "org.allbinary.data.tables.AdvertisementCampaignEntity"))
  AdvertisementCampaignInternalEntityFactory.jcell_CLASSNAME)
(define (AdvertisementCampaignInternalEntityFactory.jsetstatic_CLASSNAME value) (set! AdvertisementCampaignInternalEntityFactory.jcell_CLASSNAME value))

(define (AdvertisementCampaignInternalEntityFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (AdvertisementCampaignInternalEntityFactory.jnew_0)
  (define this (new AdvertisementCampaignInternalEntityFactory% [jclass "AdvertisementCampaignInternalEntityFactory"]))
  (AdvertisementCampaignInternalEntityFactory.jinit_0 this)
  this)

(define (AdvertisementCampaignInternalEntityFactory.jm_getInstance_0)
    (let ([_logUtil JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) "AdvertisementCampaignEntityFactory" (JR.get-field f_GET_INSTANCE _commonStrings) _e)))
            (jreturn JR.null)))])
            (jreturn (AdvertisementCampaignInternalEntity.jnew_0))))))



