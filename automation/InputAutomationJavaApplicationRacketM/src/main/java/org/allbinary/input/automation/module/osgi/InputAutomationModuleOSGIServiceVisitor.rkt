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
;; package org.allbinary.input.automation.module.osgi

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/osgi/OSGIServiceVisitorInterface.rkt"
  "../../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../../org/allbinary/input/automation/InputAutomationJFrame.rkt" (InputAutomationJFrame.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/input/automation/configuration/InputAutomationConfigurationUtil.rkt" (InputAutomationConfigurationUtil.jm_getChangeEvent_1)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/osgi/OSGIServiceVisitorInterface.rkt"))

(define InputAutomationModuleOSGIServiceVisitor%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.osgi.InputAutomationModuleOSGIServiceVisitor")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (define/public (jm_visit_1 jp1)
      (cond
        [(and #t)
         ((lambda (_anyType)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_visit_1 _anyType))))) jp1)]
        [else
         ((lambda (_osgiServiceInterface)
    (let ([_inputAutomationModuleService JR.null][_inputAutomationModuleInterfaceArray JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "visit" _e)
            (jreturn #f)))])
            (set! _inputAutomationModuleService _osgiServiceInterface)
            (set! _inputAutomationModuleInterfaceArray (JR.send _inputAutomationModuleService jm_getInputAutomationModuleInterfaceArray_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length _inputAutomationModuleInterfaceArray))
                    (let/ec jcontinue
                (JR.send (InputAutomationJFrame.jm_getInstance_0) jm_onAdd_1 (InputAutomationConfigurationUtil.jm_getChangeEvent_1 (vector-ref _inputAutomationModuleInterfaceArray _index))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn #t))))) jp1)]))))
(define (InputAutomationModuleOSGIServiceVisitor.jclassValue) InputAutomationModuleOSGIServiceVisitor%)
(JR.registerType "InputAutomationModuleOSGIServiceVisitor" InputAutomationModuleOSGIServiceVisitor%)

(define (InputAutomationModuleOSGIServiceVisitor.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (InputAutomationModuleOSGIServiceVisitor.jnew_0)
  (define this (new InputAutomationModuleOSGIServiceVisitor% [jclass "InputAutomationModuleOSGIServiceVisitor"]))
  (InputAutomationModuleOSGIServiceVisitor.jinit_0 this)
  this)



