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
;; package bundle.input.automation.module.generic

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/input/automation/module/osgi/InputAutomationModuleBundleActivator.rkt")
(lazy-require ["../../../../../org/allbinary/input/automation/module/generic/InputAutomationGenericModuleServiceFactory.rkt" (InputAutomationGenericModuleServiceFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/input/automation/module/osgi/InputAutomationModuleBundleActivator.rkt"))

(define InputAutomationGenericModuleBundleActivator%
  (class InputAutomationModuleBundleActivator%
    (super-new)
    (define/override (jm_getClass_0) "bundle.input.automation.module.generic.InputAutomationGenericModuleBundleActivator")
    (define/override (jm_init_0)
    (let ([_inputAutomationGenericModuleServiceFactory JR.null])
      (let/ec jreturn
        (set! _inputAutomationGenericModuleServiceFactory (InputAutomationGenericModuleServiceFactory.jm_getInstance_0))
        (JR.send this jm_setInputAutomationModuleInterface_1 (JR.send _inputAutomationGenericModuleServiceFactory jm_getInputAutomationModuleInterfaceArray_0))
        (JR.send this jm_setServiceFactory_1 _inputAutomationGenericModuleServiceFactory))))))
(define (InputAutomationGenericModuleBundleActivator.jclassValue) InputAutomationGenericModuleBundleActivator%)
(JR.registerType "InputAutomationGenericModuleBundleActivator" InputAutomationGenericModuleBundleActivator%)

(JR.registerClass! InputAutomationGenericModuleBundleActivator% InputAutomationModuleBundleActivator% #f)

(define (InputAutomationGenericModuleBundleActivator.jinit_0 this)
  (InputAutomationModuleBundleActivator.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (InputAutomationGenericModuleBundleActivator.jnew_0)
  (JR.clinitChain InputAutomationModuleBundleActivator%)
  (define this (new InputAutomationGenericModuleBundleActivator% [jclass "InputAutomationGenericModuleBundleActivator"]))
  (InputAutomationGenericModuleBundleActivator.jinit_0 this)
  this)



