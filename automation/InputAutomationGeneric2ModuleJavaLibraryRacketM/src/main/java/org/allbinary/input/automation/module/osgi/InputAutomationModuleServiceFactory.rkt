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
  "../../../../../../org/osgi/framework/ServiceFactory.rkt")
(lazy-require ["../../../../../../bundle/input/automation/module/InputAutomationModuleService.rkt" (InputAutomationModuleService.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/osgi/framework/ServiceFactory.rkt"))

(define InputAutomationModuleServiceFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.osgi.InputAutomationModuleServiceFactory")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_inputAutomationModuleInterfaceArray JR.null])
    (define/public (jm_getService_2 _bundle _registration)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "getService")
        (jreturn (InputAutomationModuleService.jnew_1 (JR.send this jm_getInputAutomationModuleInterfaceArray_0))))))
    (define/public (jm_ungetService_3 _bundle _registration _service)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getInputAutomationModuleInterfaceArray_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_inputAutomationModuleInterfaceArray this)))))
    (define/public (jm_setInputAutomationModuleInterfaceArray_1 _inputAutomationModuleInterfaceArray)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_inputAutomationModuleInterfaceArray this _inputAutomationModuleInterfaceArray))))))
(define (InputAutomationModuleServiceFactory.jclassValue) InputAutomationModuleServiceFactory%)
(JR.registerType "InputAutomationModuleServiceFactory" InputAutomationModuleServiceFactory%)

(define (InputAutomationModuleServiceFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn (void))))
(define (InputAutomationModuleServiceFactory.jnew_0)
  (define this (new InputAutomationModuleServiceFactory% [jclass "InputAutomationModuleServiceFactory"]))
  (InputAutomationModuleServiceFactory.jinit_0 this)
  this)



