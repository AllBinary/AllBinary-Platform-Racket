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
;; package org.allbinary.logic.control.workflow

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/lang/Integer.rkt"
  "./WorkFlowInterface.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./WorkFlowInterface.rkt"))

(define WorkFlowWrapper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.control.workflow.WorkFlowWrapper")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_anyType JR.null])
    (define/public (jm_getWorkFlowObject_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_anyType this)))))
    (define/public (jm_getName_0)
    (let ([_helperClass JR.null][_method JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Reflection Exception")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getName()" _e)))
            (raise (JR.newException "Exception" _error))))])
            (set! _helperClass (JR.javaClass (JR.get-field f_anyType this)))
            (set! _method (JR.send _helperClass jm_getMethod_2 "getName" JR.null))
            (set! _result (JR.send _method jm_invoke_2 (JR.get-field f_anyType this) JR.null))
            (jreturn _result)))))
    (define/public (jm_getStoreName_0)
    (let ([_helperClass JR.null][_method JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Reflection Exception")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getStoreName()" _e)))
            (raise (JR.newException "Exception" _error))))])
            (set! _helperClass (JR.javaClass (JR.get-field f_anyType this)))
            (set! _method (JR.send _helperClass jm_getMethod_2 "getStoreName" JR.null))
            (set! _result (JR.send _method jm_invoke_2 (JR.get-field f_anyType this) JR.null))
            (jreturn _result)))))
    (define/public (jm_process_0)
    (let ([_helperClass JR.null][_method JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Reflection Exception")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)) _e)))
            (raise (JR.newException "Exception" _error))))])
            (set! _helperClass (JR.javaClass (JR.get-field f_anyType this)))
            (set! _method (JR.send _helperClass jm_getMethod_2 (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)) JR.null))
            (set! _result (JR.send _method jm_invoke_2 (JR.get-field f_anyType this) JR.null))
            (jreturn _result)))))))
(define (WorkFlowWrapper.jclassValue) WorkFlowWrapper%)
(JR.registerType "WorkFlowWrapper" WorkFlowWrapper%)

(define (WorkFlowWrapper.jinit_1 this _anyType)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_anyType this _anyType))))
(define (WorkFlowWrapper.jnew_1 _anyType)
  (define this (new WorkFlowWrapper% [jclass "WorkFlowWrapper"]))
  (WorkFlowWrapper.jinit_1 this _anyType)
  this)



