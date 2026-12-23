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
  "../../../../../java/io/IOException.rkt"
  "../../../../../java/lang/System.rkt")
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/canvas/SpecialMessageUtil.rkt" (SpecialMessageUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(lazy-require ["./LogFormatUtil.rkt" (LogFormatUtil.jm_getInstance_0)])
(lazy-require ["./XmlRpcRemoteLogClient.rkt" (XmlRpcRemoteLogClient.jnew_1)])
(provide (all-defined-out))

;ActualPlatform
(define LogUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.log.LogUtil")
    (field [f_MESSAGE JR.null])
    (field [f_isFirstException #f])
    (field [f_timeDelayHelper JR.null])
    (field [f_abeClientInformation JR.null])
    (field [f_stringBuffer JR.null])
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
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_putFS_3 _specialMessage _className _functionName)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_put_4 _specialMessage _anyType _functionName _exception)
    (let ([_className JR.null][_message JR.null][_hashtable JR.null])
      (let/ec jreturn
        (when (not (JR.null? _exception))
            (begin
            (when (eq? (JR.send (JR.javaClass _exception) jm_compareTo_1 "org.apache.xmlrpc.XmlRpcException") 0)
                (begin
                (jreturn (void))))
            (when (eq? (JR.send (JR.javaClass _exception) jm_compareTo_1 "java.io.IOException") 0)
                (begin
                (jreturn (void))))
            (when (or (JR.get-field f_isFirstException this) (JR.send (JR.get-field f_timeDelayHelper this) jm_isTimeTNT_0))
                (begin
                (set! _className (JR.get-field f_EMPTY (CommonStrings.jm_getInstance_0)))
                (JR.set-field! f_isFirstException this #f)
                (when (and (not (JR.null? _anyType)) (not (JR.null? (JR.javaClass _anyType))))
                    (begin
                    (set! _className (JR.copyString (JR.javaClass _anyType)))))
                (set! _message (JR.send (LogFormatUtil.jm_getInstance_0) jm_get_4 _className _functionName _specialMessage _exception))
                (with-handlers ([(lambda (jerror) (JR.catches? jerror "Throwable")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                    (JR.println "Exception")
                    (JR.send _e jm_printStackTrace_0)))])
                    (JR.println "Eeeek")
                    (when (JR.null? (JR.get-field f_abeClientInformation this))
                        (begin
                        (raise (JR.newException "RuntimeException"))))
                    (set! _hashtable (JR.send (JR.get-field f_abeClientInformation this) jm_toHashtable_0))
                    (JR.send (JR.get-field f_stringBuffer this) jm_delete_2 0 (JR.valueCall (JR.get-field f_stringBuffer this) 'jm_length_0))
                    (JR.send (JR.get-field f_stringBuffer this) jm_append_1 _message)
                    (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0)))
                    (JR.send (JR.get-field f_stringBuffer this) jm_append_1 (JR.send (SpecialMessageUtil.jm_getInstance_0) jm_get_0))
                    (JR.send _hashtable jm_put_2 (JR.get-field f_MESSAGE this) (JR.send (JR.get-field f_stringBuffer this) jm_toString_0))
                    (JR.send (XmlRpcRemoteLogClient.jnew_1 (JR.get-field f_abeClientInformation this)) jm_get_1 _hashtable)))))))))))
(define (LogUtil.jclassValue) LogUtil%)
(JR.registerType "LogUtil" LogUtil%)

(define LogUtil.jcell_instance 'jnone)
(define (LogUtil.jstatic_instance)
  (when (eq? LogUtil.jcell_instance 'jnone) (set! LogUtil.jcell_instance (LogUtil.jnew_0)))
  LogUtil.jcell_instance)
(define (LogUtil.jsetstatic_instance value) (set! LogUtil.jcell_instance value))

(define (LogUtil.jinit_0 this)
    (set-field! f_MESSAGE this "message")
    (set-field! f_isFirstException this #t)
    (set-field! f_timeDelayHelper this (TimeDelayHelper.jnew_1 200000))
    
    (set-field! f_stringBuffer this (StringMaker.jnew_0))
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



