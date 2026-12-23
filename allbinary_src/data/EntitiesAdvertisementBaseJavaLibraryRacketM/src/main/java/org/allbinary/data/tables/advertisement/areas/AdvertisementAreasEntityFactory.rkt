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
;; package org.allbinary.data.tables.advertisement.areas

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./AdvertisementAreasEntity.rkt" (AdvertisementAreasEntity.jnew_0)])
(provide (all-defined-out))

(define AdvertisementAreasEntityFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.advertisement.areas.AdvertisementAreasEntityFactory")))
(define (AdvertisementAreasEntityFactory.jclassValue) AdvertisementAreasEntityFactory%)
(JR.registerType "AdvertisementAreasEntityFactory" AdvertisementAreasEntityFactory%)

(define AdvertisementAreasEntityFactory.jcell_CLASSNAME 'jnone)
(define (AdvertisementAreasEntityFactory.jstatic_CLASSNAME)
  (when (eq? AdvertisementAreasEntityFactory.jcell_CLASSNAME 'jnone) (set! AdvertisementAreasEntityFactory.jcell_CLASSNAME "org.allbinary.data.tables.AdvertisementEntity"))
  AdvertisementAreasEntityFactory.jcell_CLASSNAME)
(define (AdvertisementAreasEntityFactory.jsetstatic_CLASSNAME value) (set! AdvertisementAreasEntityFactory.jcell_CLASSNAME value))

(define (AdvertisementAreasEntityFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (AdvertisementAreasEntityFactory.jnew_0)
  (define this (new AdvertisementAreasEntityFactory% [jclass "AdvertisementAreasEntityFactory"]))
  (AdvertisementAreasEntityFactory.jinit_0 this)
  this)

(define (AdvertisementAreasEntityFactory.jm_getInstance_0)
    (let ([_logUtil JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) "AdvertisementAreasEntityFactory" (JR.get-field f_GET_INSTANCE _commonStrings) _e)))
            (jreturn JR.null)))])
            (jreturn (AdvertisementAreasEntity.jnew_0))))))



