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
;; package org.allbinary.logic.visual.transform.info

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../../../org/allbinary/business/context/modules/storefront/StoreFrontFactory.rkt" (StoreFrontFactory.jm_getInstance_1)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/http/request/session/WeblisketSession.rkt" (WeblisketSession.jnew_2)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./TransformInfoHttpContext.rkt" (TransformInfoHttpContext.jnew_2)])
(lazy-require ["./TransformInfoHttpStore.rkt" (TransformInfoHttpStore.jnew_3)])
(provide (all-defined-out))

(define TransformInfoHttpFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.TransformInfoHttpFactory")))
(define (TransformInfoHttpFactory.jclassValue) TransformInfoHttpFactory%)
(JR.registerType "TransformInfoHttpFactory" TransformInfoHttpFactory%)

(define (TransformInfoHttpFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (TransformInfoHttpFactory.jnew_0)
  (define this (new TransformInfoHttpFactory% [jclass "TransformInfoHttpFactory"]))
  (TransformInfoHttpFactory.jinit_0 this)
  this)

(define (TransformInfoHttpFactory.jm_getInstance_2 _propertiesHashMap _pageContext)
    (let ([_logUtil JR.null][_weblisketSession JR.null][_storeFrontInterface JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) "TransformInfoFactory" (JR.get-field f_GET_INSTANCE _commonStrings) _e)))
            (raise _e)))])
            (set! _weblisketSession (WeblisketSession.jnew_2 _propertiesHashMap _pageContext))
            (if (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 (JR.send _weblisketSession jm_getStoreName_0)))
                (begin
                (set! _storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (JR.send _weblisketSession jm_getStoreName_0)))
                (if (not (JR.null? _storeFrontInterface))
                    (begin
                    (jreturn (TransformInfoHttpStore.jnew_3 _storeFrontInterface _propertiesHashMap _pageContext)))
                    (begin
                    (raise (JR.newException "Exception" (JR.concat "No StoreFront with: " (JR.send _weblisketSession jm_getStoreName_0)))))))
                (begin
                (jreturn (TransformInfoHttpContext.jnew_2 _propertiesHashMap _pageContext))))))))



