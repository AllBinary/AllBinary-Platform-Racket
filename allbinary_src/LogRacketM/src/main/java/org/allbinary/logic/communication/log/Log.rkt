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
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogFormatUtil.rkt" (LogFormatUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define Log%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.log.Log")
    (field [f_logFormatUtil JR.null])
    (field [f_specialMessage JR.null])
    (field [f_anyType JR.null])
    (field [f_functionName JR.null])
    (field [f_exception JR.null])
    (define/public (jm_getSpecialMessage_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_specialMessage this)))))
    (define/public (jm_getObject_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_anyType this)))))
    (define/public (jm_getFunctionName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_functionName this)))))
    (define/public (jm_getThrowable_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_exception this)))))
    (define/override (jm_toString_0)
    (let ([_className JR.null][_clazz JR.null])
      (let/ec jreturn
        (set! _className (JR.get-field f_EMPTY (CommonStrings.jm_getInstance_0)))
        (set! _clazz (JR.javaClass (JR.get-field f_anyType this)))
        (when (not (JR.null? _clazz))
            (begin
            (set! _className _clazz)))
        (jreturn (JR.send (JR.get-field f_logFormatUtil this) jm_get_4 _className (JR.get-field f_functionName this) (JR.get-field f_specialMessage this) (JR.get-field f_exception this))))))))
(define (Log.jclassValue) Log%)
(JR.registerType "Log" Log%)

(define (Log.jinit_4 this _specialMessage _anyType _functionName _exception)
    (JR.set-field! f_logFormatUtil this (LogFormatUtil.jm_getInstance_0))
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_specialMessage this _specialMessage)
        (JR.set-field! f_anyType this _anyType)
        (JR.set-field! f_functionName this _functionName)
        (JR.set-field! f_exception this _exception))))
(define (Log.jnew_4 _specialMessage _anyType _functionName _exception)
  (define this (new Log% [jclass "Log"]))
  (Log.jinit_4 this _specialMessage _anyType _functionName _exception)
  this)



