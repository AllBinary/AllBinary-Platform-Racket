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
;; package bundle.input.automation.module

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./InputAutomationModuleServiceInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./InputAutomationModuleServiceInterface.rkt"))

(define InputAutomationModuleService%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "bundle.input.automation.module.InputAutomationModuleService")
    (field [f_inputAutomationModuleInterfaceArray JR.null])
    (define/public (jm_getInputAutomationModuleInterfaceArray_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_inputAutomationModuleInterfaceArray this)))))
    (define/public (jm_setInputAutomationModuleInterfaceArray_1 _inputAutomationModuleInterfaceArray)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_inputAutomationModuleInterfaceArray this _inputAutomationModuleInterfaceArray))))))
(define (InputAutomationModuleService.jclassValue) InputAutomationModuleService%)
(JR.registerType "InputAutomationModuleService" InputAutomationModuleService%)

(define (InputAutomationModuleService.jinit_1 this _inputAutomationModuleInterfaceArray)
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setInputAutomationModuleInterfaceArray_1 _inputAutomationModuleInterfaceArray))))
(define (InputAutomationModuleService.jnew_1 _inputAutomationModuleInterfaceArray)
  (define this (new InputAutomationModuleService% [jclass "InputAutomationModuleService"]))
  (InputAutomationModuleService.jinit_1 this _inputAutomationModuleInterfaceArray)
  this)



