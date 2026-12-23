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
(provide (all-defined-out))

(define InputAutomationConfigurationModuleChangeEvent%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.configuration.InputAutomationConfigurationModuleChangeEvent")
    (field [f_inputAutomationModuleConfiguration JR.null])
    (define/public (jm_getInputAutomationModuleConfiguration_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_inputAutomationModuleConfiguration this)))))
    (define/public (jm_setInputAutomationModuleConfiguration_1 _inputAutomationModuleConfiguration)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_inputAutomationModuleConfiguration this _inputAutomationModuleConfiguration))))))
(define (InputAutomationConfigurationModuleChangeEvent.jclassValue) InputAutomationConfigurationModuleChangeEvent%)
(JR.registerType "InputAutomationConfigurationModuleChangeEvent" InputAutomationConfigurationModuleChangeEvent%)

(define (InputAutomationConfigurationModuleChangeEvent.jinit_1 this _inputAutomationModuleConfiguration)
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setInputAutomationModuleConfiguration_1 _inputAutomationModuleConfiguration))))
(define (InputAutomationConfigurationModuleChangeEvent.jnew_1 _inputAutomationModuleConfiguration)
  (define this (new InputAutomationConfigurationModuleChangeEvent% [jclass "InputAutomationConfigurationModuleChangeEvent"]))
  (InputAutomationConfigurationModuleChangeEvent.jinit_1 this _inputAutomationModuleConfiguration)
  this)



