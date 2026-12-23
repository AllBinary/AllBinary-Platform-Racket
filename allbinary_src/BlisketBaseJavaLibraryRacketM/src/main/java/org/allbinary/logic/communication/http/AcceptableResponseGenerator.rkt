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
;; package org.allbinary.logic.communication.http

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./AcceptableResponseUtil.rkt" (AcceptableResponseUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define AcceptableResponseGenerator%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.http.AcceptableResponseGenerator")
    (field [f_logUtil JR.null])
    (define/public (jm_get_1 _httpServletRequest)
    (let ([_commonStrings JR.null][_acceptableResponseUtil JR.null][_acceptable JR.null][_result JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_GET _commonStrings) _e)))
            (raise _e)))])
            (set! _acceptableResponseUtil (AcceptableResponseUtil.jm_getInstance_0))
            (set! _acceptable (JR.send _httpServletRequest jm_getHeader_1 "accept"))
            (set! _result (JR.send _acceptableResponseUtil jm_getTagName_1 0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTP (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Request Type: " _acceptable) this (JR.get-field f_GET _commonStrings))))
            (when (not (JR.null? _acceptable))
                (begin
                (set! _size (JR.send _acceptableResponseUtil jm_size_0))
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (< _index _size)
                        (let/ec jcontinue
                    (when (eq? (JR.compareTo _acceptable (JR.send _acceptableResponseUtil jm_get_1 _index)) 0)
                        (begin
                        (set! _result (JR.send _acceptableResponseUtil jm_getTagName_1 _index)))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTP (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Response Type: " _result) this (JR.get-field f_GET _commonStrings))))
            (jreturn _result)))))))
(define (AcceptableResponseGenerator.jclassValue) AcceptableResponseGenerator%)
(JR.registerType "AcceptableResponseGenerator" AcceptableResponseGenerator%)

(define AcceptableResponseGenerator.jcell_instance 'jnone)
(define (AcceptableResponseGenerator.jstatic_instance)
  (when (eq? AcceptableResponseGenerator.jcell_instance 'jnone) (set! AcceptableResponseGenerator.jcell_instance (AcceptableResponseGenerator.jnew_0)))
  AcceptableResponseGenerator.jcell_instance)
(define (AcceptableResponseGenerator.jsetstatic_instance value) (set! AcceptableResponseGenerator.jcell_instance value))

(define (AcceptableResponseGenerator.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (AcceptableResponseGenerator.jnew_0)
  (define this (new AcceptableResponseGenerator% [jclass "AcceptableResponseGenerator"]))
  (AcceptableResponseGenerator.jinit_0 this)
  this)

(define (AcceptableResponseGenerator.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AcceptableResponseGenerator.jstatic_instance)))))



