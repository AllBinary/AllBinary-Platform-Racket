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
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../playn/core/PlayN.rkt" (PlayN.jm_getInstance_0)])
(lazy-require ["./LogFormatUtil.rkt" (LogFormatUtil.jm_getInstance_0)])
(lazy-require ["./PreLogUtil.rkt" (PreLogUtil.jm_getClassName_1)])
(provide (all-defined-out))

;ActualPlatform
(define LogUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.log.LogUtil")
    (field [f_logFormatUtil JR.null])
    (field [f_LOG_SUCCESS JR.null])
    (define/public (jm_putL_1 _log)
    (let ([_specialMessage JR.null][_anyType JR.null][_functionName JR.null][_exception JR.null])
      (let/ec jreturn
        (when (JR.null? _log)
            (begin
            (jreturn (void))))
        (set! _specialMessage (JR.send _log jm_getSpecialMessage_0))
        (set! _anyType (JR.send _log jm_getObject_0))
        (set! _functionName (JR.send _log jm_getFunctionName_0))
        (set! _exception (JR.send _log jm_getThrowable_0))
        (JR.send this jm_put_4 _specialMessage _anyType _functionName _exception))))
    (define/public (jm_putF_3 _specialMessage _anyType _functionName)
    (let ([_className JR.null][_message JR.null][_playN JR.null])
      (let/ec jreturn
        (set! _className (PreLogUtil.jm_getClassName_1 _anyType))
        (when (JR.null? _className)
            (begin
            (set! _className (JR.get-field f_EMPTY (CommonStrings.jm_getInstance_0)))))
        (set! _message (JR.send (JR.get-field f_logFormatUtil this) jm_getS_3 _className _functionName _specialMessage))
        (set! _playN (PlayN.jm_getInstance_0))
        (JR.send (JR.send _playN jm_log_0) jm_debug_1 (JR.concat (JR.get-field f_LOG_SUCCESS this) _message)))))
    (define/public (jm_putFS_3 _specialMessage _className _functionName)
    (let ([_message JR.null][_playN JR.null])
      (let/ec jreturn
        (set! _message (JR.send (JR.get-field f_logFormatUtil this) jm_getS_3 _className _functionName _specialMessage))
        (set! _playN (PlayN.jm_getInstance_0))
        (JR.send (JR.send _playN jm_log_0) jm_debug_1 (JR.concat (JR.get-field f_LOG_SUCCESS this) _message)))))
    (define/public (jm_put_4 _specialMessage _anyType _functionName _exception)
    (let ([_className JR.null][_message JR.null][_playN JR.null])
      (let/ec jreturn
        (set! _className (PreLogUtil.jm_getClassName_1 _anyType))
        (when (JR.null? _className)
            (begin
            (set! _className (JR.get-field f_EMPTY (CommonStrings.jm_getInstance_0)))))
        (set! _message (JR.send (JR.get-field f_logFormatUtil this) jm_get_4 _className _functionName _specialMessage _exception))
        (set! _playN (PlayN.jm_getInstance_0))
        (if (not (JR.null? _exception))
            (begin
            (JR.send (JR.send _playN jm_log_0) jm_error_2 (JR.concat (JR.get-field f_LOG_SUCCESS this) _message) _exception))
            (begin
            (JR.send (JR.send _playN jm_log_0) jm_debug_1 (JR.concat (JR.get-field f_LOG_SUCCESS this) _message)))))))))
(define (LogUtil.jclassValue) LogUtil%)
(JR.registerType "LogUtil" LogUtil%)

(define LogUtil.jcell_instance 'jnone)
(define (LogUtil.jstatic_instance)
  (when (eq? LogUtil.jcell_instance 'jnone) (set! LogUtil.jcell_instance (LogUtil.jnew_0)))
  LogUtil.jcell_instance)
(define (LogUtil.jsetstatic_instance value) (set! LogUtil.jcell_instance value))

(define (LogUtil.jinit_0 this)
    (set-field! f_logFormatUtil this (LogFormatUtil.jm_getInstance_0))
    (set-field! f_LOG_SUCCESS this "org.allbinary: ")
    (let ()
      (let/ec jreturn (void))))
(define (LogUtil.jnew_0)
  (define this (new LogUtil% [jclass "LogUtil"]))
  (LogUtil.jinit_0 this)
  this)

(define (LogUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (LogUtil.jstatic_instance)))))



