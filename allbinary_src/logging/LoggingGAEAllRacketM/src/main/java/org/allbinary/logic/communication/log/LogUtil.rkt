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
  "../../../../../java/util/logging/Level.rkt"
  "../../../../../java/util/logging/Logger.rkt")
(lazy-require ["../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./LogFormatUtil.rkt" (LogFormatUtil.jm_getInstance_0)])
(provide (all-defined-out))

;ActualPlatform
(define LogUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.log.LogUtil")
    (field [f_logger JR.null])
    (field [f_logFormatUtil JR.null])
    (define/public (jm_putL_1 _log)
    (let ([_specialMessage JR.null][_anyType JR.null][_functionName JR.null][_exception JR.null])
      (let/ec jreturn
        (set! _specialMessage (JR.send _log jm_getSpecialMessage_0))
        (set! _anyType (JR.send _log jm_getObject_0))
        (set! _functionName (JR.send _log jm_getFunctionName_0))
        (set! _exception (JR.send _log jm_getThrowable_0))
        (JR.send this jm_put_4 _specialMessage _anyType _functionName _exception))))
    (define/public (jm_putF_3 _specialMessage _anyType _functionName)
    (let ()
      (let/ec jreturn
        (JR.send this jm_put_4 _specialMessage _anyType _functionName (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))))
    (define/public (jm_putFS_3 _specialMessage _className _functionName)
    (let ()
      (let/ec jreturn
        (JR.send this jm_putS_4 _specialMessage _className _functionName (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))))
    (define/public (jm_put_4 _specialMessage _anyType _functionName _exception)
    (let ([_className JR.null][_clazz JR.null][_message JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (void)))])
            (set! _className (JR.get-field f_EMPTY (CommonStrings.jm_getInstance_0)))
            (set! _clazz (JR.javaClass _anyType))
            (when (not (JR.null? _clazz))
                (begin
                (set! _className _clazz)))
            (set! _message (JR.send (JR.get-field f_logFormatUtil this) jm_getS_3 _className _functionName _specialMessage))
            (if (not (JR.null? _exception))
                (begin
                (JR.send (JR.get-field f_logger this) jm_log_3 (Level.jstatic_SEVERE) _message _exception))
                (begin
                (JR.send (JR.get-field f_logger this) jm_log_2 (Level.jstatic_INFO) _message)))))))
    (define/public (jm_putS_4 _specialMessage _className _functionName _exception)
    (let ([_message JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (void)))])
            (set! _message (JR.send (JR.get-field f_logFormatUtil this) jm_getS_3 _className _functionName _specialMessage))
            (if (not (JR.null? _exception))
                (begin
                (JR.send (JR.get-field f_logger this) jm_log_3 (Level.jstatic_SEVERE) _message _exception))
                (begin
                (JR.send (JR.get-field f_logger this) jm_log_2 (Level.jstatic_INFO) _message)))))))))
(define (LogUtil.jclassValue) LogUtil%)
(JR.registerType "LogUtil" LogUtil%)

(define LogUtil.jcell_instance 'jnone)
(define (LogUtil.jstatic_instance)
  (when (eq? LogUtil.jcell_instance 'jnone) (set! LogUtil.jcell_instance (LogUtil.jnew_0)))
  LogUtil.jcell_instance)
(define (LogUtil.jsetstatic_instance value) (set! LogUtil.jcell_instance value))

(define (LogUtil.jinit_0 this)
    (set-field! f_logger this (Logger.jm_getLogger_1 "org.allbinary.logic.communication.log.LogUtil"))
    (set-field! f_logFormatUtil this (LogFormatUtil.jm_getInstance_0))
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



