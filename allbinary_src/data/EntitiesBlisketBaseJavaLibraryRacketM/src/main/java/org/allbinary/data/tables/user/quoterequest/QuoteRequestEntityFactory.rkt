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
;; package org.allbinary.data.tables.user.quoterequest

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./QuoteRequestEntity.rkt" (QuoteRequestEntity.jnew_0)])
(provide (all-defined-out))

(define QuoteRequestEntityFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.user.quoterequest.QuoteRequestEntityFactory")
    (field [f_logUtil JR.null])
    (define/public (jm_getQuoteRequestEntityInstance_0)
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_GET_INSTANCE _commonStrings) _e)))
            (jreturn JR.null)))])
            (jreturn (QuoteRequestEntity.jnew_0))))))))
(define (QuoteRequestEntityFactory.jclassValue) QuoteRequestEntityFactory%)
(JR.registerType "QuoteRequestEntityFactory" QuoteRequestEntityFactory%)

(define QuoteRequestEntityFactory.jcell_instance 'jnone)
(define (QuoteRequestEntityFactory.jstatic_instance)
  (when (eq? QuoteRequestEntityFactory.jcell_instance 'jnone) (set! QuoteRequestEntityFactory.jcell_instance (QuoteRequestEntityFactory.jnew_0)))
  QuoteRequestEntityFactory.jcell_instance)
(define (QuoteRequestEntityFactory.jsetstatic_instance value) (set! QuoteRequestEntityFactory.jcell_instance value))

(define (QuoteRequestEntityFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (QuoteRequestEntityFactory.jnew_0)
  (define this (new QuoteRequestEntityFactory% [jclass "QuoteRequestEntityFactory"]))
  (QuoteRequestEntityFactory.jinit_0 this)
  this)

(define (QuoteRequestEntityFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (QuoteRequestEntityFactory.jstatic_instance)))))



