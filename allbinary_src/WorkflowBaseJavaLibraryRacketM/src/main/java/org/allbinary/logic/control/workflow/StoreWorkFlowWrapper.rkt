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
  "./WorkFlowWrapper.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./WorkFlowWrapper.rkt"))

(define StoreWorkFlowWrapper%
  (class WorkFlowWrapper%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.control.workflow.StoreWorkFlowWrapper")
    (define/override (jm_getStoreName_0)
    (let ([_helperClass JR.null][_method JR.null][_result JR.null][_error JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Reflection Exception")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this "getStoreName()" _e)))
            (raise (JR.newException "Exception" _error))))])
            (set! _helperClass (JR.javaClass (JR.send this jm_getWorkFlowObject_0)))
            (set! _method (JR.send _helperClass jm_getMethod_2 "getStoreName" JR.null))
            (set! _result (JR.send _method jm_invoke_2 (JR.send this jm_getWorkFlowObject_0) JR.null))
            (jreturn _result)))))))
(define (StoreWorkFlowWrapper.jclassValue) StoreWorkFlowWrapper%)
(JR.registerType "StoreWorkFlowWrapper" StoreWorkFlowWrapper%)

(JR.registerClass! StoreWorkFlowWrapper% WorkFlowWrapper% #f)

(define (StoreWorkFlowWrapper.jinit_1 this _anyType)
  (WorkFlowWrapper.jinit_1 this _anyType)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (StoreWorkFlowWrapper.jnew_1 _anyType)
  (JR.clinitChain WorkFlowWrapper%)
  (define this (new StoreWorkFlowWrapper% [jclass "StoreWorkFlowWrapper"]))
  (StoreWorkFlowWrapper.jinit_1 this _anyType)
  this)



