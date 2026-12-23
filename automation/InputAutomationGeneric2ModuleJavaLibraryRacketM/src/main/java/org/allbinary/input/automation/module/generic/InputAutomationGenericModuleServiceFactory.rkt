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
;; package org.allbinary.input.automation.module.generic

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/input/automation/module/osgi/InputAutomationModuleServiceFactory.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["./GenericModuleFactory.rkt" (GenericModuleFactory.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/input/automation/module/osgi/InputAutomationModuleServiceFactory.rkt"))

(define InputAutomationGenericModuleServiceFactory%
  (class InputAutomationModuleServiceFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.generic.InputAutomationGenericModuleServiceFactory")))
(define (InputAutomationGenericModuleServiceFactory.jclassValue) InputAutomationGenericModuleServiceFactory%)
(JR.registerType "InputAutomationGenericModuleServiceFactory" InputAutomationGenericModuleServiceFactory%)

(JR.registerClass! InputAutomationGenericModuleServiceFactory% InputAutomationModuleServiceFactory% #f)

(define InputAutomationGenericModuleServiceFactory.jcell_inputAutomationGenericModuleServiceFactory 'jnone)
(define (InputAutomationGenericModuleServiceFactory.jstatic_inputAutomationGenericModuleServiceFactory)
  (JR.clinitChain InputAutomationModuleServiceFactory%)
  (when (eq? InputAutomationGenericModuleServiceFactory.jcell_inputAutomationGenericModuleServiceFactory 'jnone) (set! InputAutomationGenericModuleServiceFactory.jcell_inputAutomationGenericModuleServiceFactory (InputAutomationGenericModuleServiceFactory.jnew_0)))
  InputAutomationGenericModuleServiceFactory.jcell_inputAutomationGenericModuleServiceFactory)
(define (InputAutomationGenericModuleServiceFactory.jsetstatic_inputAutomationGenericModuleServiceFactory value)
  (JR.clinitChain InputAutomationModuleServiceFactory%) (set! InputAutomationGenericModuleServiceFactory.jcell_inputAutomationGenericModuleServiceFactory value))

(define (InputAutomationGenericModuleServiceFactory.jinit_0 this)
  (InputAutomationModuleServiceFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ([_inputAutomationModuleInterfaceArray JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (set! _inputAutomationModuleInterfaceArray (JR.newArray JR.null 1))
            (vector-set! _inputAutomationModuleInterfaceArray 0 (GenericModuleFactory.jnew_0))
            (JR.send this jm_setInputAutomationModuleInterfaceArray_1 _inputAutomationModuleInterfaceArray)))))
(define (InputAutomationGenericModuleServiceFactory.jnew_0)
  (JR.clinitChain InputAutomationModuleServiceFactory%)
  (define this (new InputAutomationGenericModuleServiceFactory% [jclass "InputAutomationGenericModuleServiceFactory"]))
  (InputAutomationGenericModuleServiceFactory.jinit_0 this)
  this)

(define (InputAutomationGenericModuleServiceFactory.jm_getInstance_0)
  (JR.clinitChain InputAutomationModuleServiceFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (InputAutomationGenericModuleServiceFactory.jstatic_inputAutomationGenericModuleServiceFactory)))))



