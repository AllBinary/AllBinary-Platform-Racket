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
;; package org.allbinary.data.tables.advertisement.sales

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./AffiliateSalesEntity.rkt" (AffiliateSalesEntity.jnew_0)])
(provide (all-defined-out))

(define AffiliateSalesEntityFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.advertisement.sales.AffiliateSalesEntityFactory")))
(define (AffiliateSalesEntityFactory.jclassValue) AffiliateSalesEntityFactory%)
(JR.registerType "AffiliateSalesEntityFactory" AffiliateSalesEntityFactory%)

(define AffiliateSalesEntityFactory.jcell_CLASSNAME 'jnone)
(define (AffiliateSalesEntityFactory.jstatic_CLASSNAME)
  (when (eq? AffiliateSalesEntityFactory.jcell_CLASSNAME 'jnone) (set! AffiliateSalesEntityFactory.jcell_CLASSNAME "org.allbinary.data.tables.AffiliatesSalesEntity"))
  AffiliateSalesEntityFactory.jcell_CLASSNAME)
(define (AffiliateSalesEntityFactory.jsetstatic_CLASSNAME value) (set! AffiliateSalesEntityFactory.jcell_CLASSNAME value))

(define (AffiliateSalesEntityFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (AffiliateSalesEntityFactory.jnew_0)
  (define this (new AffiliateSalesEntityFactory% [jclass "AffiliateSalesEntityFactory"]))
  (AffiliateSalesEntityFactory.jinit_0 this)
  this)

(define (AffiliateSalesEntityFactory.jm_getInstance_0)
    (let ([_logUtil JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) "AffiliateEntityFactory" (JR.get-field f_GET_INSTANCE _commonStrings) _e)))
            (jreturn JR.null)))])
            (jreturn (AffiliateSalesEntity.jnew_0))))))



