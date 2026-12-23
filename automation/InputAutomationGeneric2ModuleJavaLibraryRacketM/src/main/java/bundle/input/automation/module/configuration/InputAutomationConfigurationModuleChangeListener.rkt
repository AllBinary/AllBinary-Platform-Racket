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
;; package bundle.input.automation.module.configuration

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define InputAutomationConfigurationModuleChangeListener%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "bundle.input.automation.module.configuration.InputAutomationConfigurationModuleChangeListener")
    (define/public (jm_onAdd_1 _inputAutomationConfigurationChangeEvent)
      (raise (JR.newException "AbstractMethodError" "onAdd")))
    (define/public (jm_onRemove_1 _inputAutomationConfigurationChangeEvent)
      (raise (JR.newException "AbstractMethodError" "onRemove")))))
(define (InputAutomationConfigurationModuleChangeListener.jclassValue) InputAutomationConfigurationModuleChangeListener%)
(JR.registerType "InputAutomationConfigurationModuleChangeListener" InputAutomationConfigurationModuleChangeListener%)

(define (InputAutomationConfigurationModuleChangeListener.jinit_0 this)
  (void))
(define (InputAutomationConfigurationModuleChangeListener.jnew_0)
  (define this (new InputAutomationConfigurationModuleChangeListener% [jclass "InputAutomationConfigurationModuleChangeListener"]))
  (InputAutomationConfigurationModuleChangeListener.jinit_0 this)
  this)



