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
;; package org.allbinary.globals

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./UrlGlobalsView.rkt" (UrlGlobalsView.jnew_0)])
(provide (all-defined-out))

(define UrlGlobalsViewFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.globals.UrlGlobalsViewFactory")))
(define (UrlGlobalsViewFactory.jclassValue) UrlGlobalsViewFactory%)
(JR.registerType "UrlGlobalsViewFactory" UrlGlobalsViewFactory%)

(define (UrlGlobalsViewFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (UrlGlobalsViewFactory.jnew_0)
  (define this (new UrlGlobalsViewFactory% [jclass "UrlGlobalsViewFactory"]))
  (UrlGlobalsViewFactory.jinit_0 this)
  this)

(define (UrlGlobalsViewFactory.jm_getInstance_0)
    (let ([_logUtil JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) "GlobalsViewFactory" (JR.get-field f_GET_INSTANCE _commonStrings) _e)))
            (jreturn JR.null)))])
            (jreturn (UrlGlobalsView.jnew_0))))))



