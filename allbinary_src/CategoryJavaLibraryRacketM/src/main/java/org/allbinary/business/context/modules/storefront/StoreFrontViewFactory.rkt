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
;; package org.allbinary.business.context.modules.storefront

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/data/tables/context/module/storefronts/StoreFrontsEntityFactory.rkt" (StoreFrontsEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./StoreFrontView.rkt" (StoreFrontView.jnew_1)])
(provide (all-defined-out))

(define StoreFrontViewFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.modules.storefront.StoreFrontViewFactory")
    (field [f_logUtil JR.null])))
(define (StoreFrontViewFactory.jclassValue) StoreFrontViewFactory%)
(JR.registerType "StoreFrontViewFactory" StoreFrontViewFactory%)

(define (StoreFrontViewFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (StoreFrontViewFactory.jnew_0)
  (define this (new StoreFrontViewFactory% [jclass "StoreFrontViewFactory"]))
  (StoreFrontViewFactory.jinit_0 this)
  this)

(define (StoreFrontViewFactory.jm_getInstance_1 _storeName)
    (let ([_logUtil JR.null][_storeFronts JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) "StoreFrontFactory" (JR.get-field f_GET_INSTANCE _commonStrings) _e)))
            (jreturn JR.null)))])
            (set! _storeFronts (JR.send (StoreFrontsEntityFactory.jm_getInstance_0) jm_getStoreFrontsEntityInstance_0))
            (jreturn (StoreFrontView.jnew_1 (JR.send _storeFronts jm_getStoreFrontInterface_1 _storeName)))))))



