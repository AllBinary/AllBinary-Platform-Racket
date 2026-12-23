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
;; package org.allbinary.input.automation.configuration

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/input/automation/module/configuration/InputAutomationModuleConfiguration.rkt" (InputAutomationModuleConfiguration.jnew_1)])
(lazy-require ["./InputAutomationConfigurationModuleChangeEvent.rkt" (InputAutomationConfigurationModuleChangeEvent.jnew_1)])
(provide (all-defined-out))

(define InputAutomationConfigurationUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.configuration.InputAutomationConfigurationUtil")))
(define (InputAutomationConfigurationUtil.jclassValue) InputAutomationConfigurationUtil%)
(JR.registerType "InputAutomationConfigurationUtil" InputAutomationConfigurationUtil%)

(define (InputAutomationConfigurationUtil.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (InputAutomationConfigurationUtil.jnew_0)
  (define this (new InputAutomationConfigurationUtil% [jclass "InputAutomationConfigurationUtil"]))
  (InputAutomationConfigurationUtil.jinit_0 this)
  this)

(define (InputAutomationConfigurationUtil.jm_getChangeEvent_1 _inputAutomationModuleInterface)
    (let ([_inputAutomationModuleConfiguration JR.null][_inputAutomationConfigurationModuleChangeEvent JR.null])
      (let/ec jreturn
        (set! _inputAutomationModuleConfiguration (InputAutomationModuleConfiguration.jnew_1 _inputAutomationModuleInterface))
        (set! _inputAutomationConfigurationModuleChangeEvent (InputAutomationConfigurationModuleChangeEvent.jnew_1 _inputAutomationModuleConfiguration))
        (jreturn _inputAutomationConfigurationModuleChangeEvent))))



