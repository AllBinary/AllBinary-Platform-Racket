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
;; package org.allbinary.logic.communication.log

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/lang/JavaNative.rkt")
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../playn/core/PlayN.rkt" (PlayN.jm_getInstance_0)])
(lazy-require ["./LogFormatUtil.rkt" (LogFormatUtil.jm_getInstance_0)])
(provide (all-defined-out))

;ActualPlatform
(define PreLogUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.log.PreLogUtil")))
(define (PreLogUtil.jclassValue) PreLogUtil%)
(JR.registerType "PreLogUtil" PreLogUtil%)

(define PreLogUtil.jcell_LOG_SUCCESS 'jnone)
(define (PreLogUtil.jstatic_LOG_SUCCESS)
  (when (eq? PreLogUtil.jcell_LOG_SUCCESS 'jnone) (set! PreLogUtil.jcell_LOG_SUCCESS "org.allbinary: "))
  PreLogUtil.jcell_LOG_SUCCESS)
(define (PreLogUtil.jsetstatic_LOG_SUCCESS value) (set! PreLogUtil.jcell_LOG_SUCCESS value))

(define (PreLogUtil.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (PreLogUtil.jnew_0)
  (define this (new PreLogUtil% [jclass "PreLogUtil"]))
  (PreLogUtil.jinit_0 this)
  this)

(define (PreLogUtil.jm_put_3 _specialMessage _anyType _functionName)
    (let ([_className JR.null][_message JR.null])
      (let/ec jreturn
        (set! _className (PreLogUtil.jm_getClassName_1 _anyType))
        (when (JR.null? _className)
            (begin
            (set! _className (JR.get-field f_EMPTY (CommonStrings.jm_getInstance_0)))))
        (set! _className (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 _className) jm_append_1 (JR.get-field f_FORWARD_SLASH (CommonSeps.jm_getInstance_0))) jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 _anyType)) jm_toString_0))
        (set! _message (JR.send (LogFormatUtil.jm_getInstance_0) jm_getS_3 _className _functionName _specialMessage))
        (JR.send (JR.send (PlayN.jm_getInstance_0) jm_log_0) jm_debug_1 (JR.concat (PreLogUtil.jstatic_LOG_SUCCESS) _message)))))

(define (PreLogUtil.jm_putOE_4 _specialMessage _anyType _functionName _exception)
    (let ([_className JR.null][_message JR.null])
      (let/ec jreturn
        (set! _className (PreLogUtil.jm_getClassName_1 _anyType))
        (when (JR.null? _className)
            (begin
            (set! _className (JR.get-field f_EMPTY (CommonStrings.jm_getInstance_0)))))
        (set! _className (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 _className) jm_append_1 (JR.get-field f_FORWARD_SLASH (CommonSeps.jm_getInstance_0))) jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 _anyType)) jm_toString_0))
        (set! _message (JR.send (LogFormatUtil.jm_getInstance_0) jm_get_4 _className _functionName _specialMessage _exception))
        (JR.send (JR.send (PlayN.jm_getInstance_0) jm_log_0) jm_error_2 (JR.concat (PreLogUtil.jstatic_LOG_SUCCESS) _message) _exception))))

(define (PreLogUtil.jm_putS_3 _specialMessage _className _functionName)
    (let ([_message JR.null])
      (let/ec jreturn
        (set! _message (JR.send (LogFormatUtil.jm_getInstance_0) jm_getS_3 _className _functionName _specialMessage))
        (JR.send (JR.send (PlayN.jm_getInstance_0) jm_log_0) jm_debug_1 (JR.concat (PreLogUtil.jstatic_LOG_SUCCESS) _message)))))

(define (PreLogUtil.jm_putSE_4 _specialMessage _className _functionName _exception)
    (let ([_message JR.null])
      (let/ec jreturn
        (set! _message (JR.send (LogFormatUtil.jm_getInstance_0) jm_get_4 _className _functionName _specialMessage _exception))
        (JR.send (JR.send (PlayN.jm_getInstance_0) jm_log_0) jm_error_2 (JR.concat (PreLogUtil.jstatic_LOG_SUCCESS) _message) _exception))))

(define (PreLogUtil.jm_getClassName_1 _anyType)
      (raise (JR.newException "UnsupportedOperationException" "native method PreLogUtil.getClassName has a parameter or result type the Racket JNI runtime does not pass")))



