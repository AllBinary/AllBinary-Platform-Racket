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
  "../../../../../../org/allbinary/input/automation/module/AbstractInputAutomationFactory.rkt")
(lazy-require ["../../../../../../org/allbinary/input/automation/module/InputAutomationModuleData.rkt" (InputAutomationModuleData.jstatic_MODULE_NAME_END)])
(lazy-require ["../../../../../../org/allbinary/input/automation/module/generic/configuration/GenericModuleConfigurationJPanel.rkt" (GenericModuleConfigurationJPanel.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/input/automation/module/generic/constraints/NoImageComparatorConstraints.rkt" (NoImageComparatorConstraints.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/input/automation/module/generic/constraints/NoMotionRectangleConstraints.rkt" (NoMotionRectangleConstraints.jnew_0)])
(lazy-require ["./GenericInputAutomationAction.rkt" (GenericInputAutomationAction.jnew_0)])
(lazy-require ["./GenericInputAutomationWorker.rkt" (GenericInputAutomationWorker.jnew_4)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/input/automation/module/AbstractInputAutomationFactory.rkt"))

(define GenericModuleFactory%
  (class AbstractInputAutomationFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.generic.GenericModuleFactory")
    (define/override (jm_getInstance_0)
    (let ([_genericProfile JR.null][_inputAutomationActionInterface JR.null])
      (let/ec jreturn
        (set! _genericProfile (JR.send (JR.send this jm_getConfigurationJPanel_0) jm_getSelectedGenericProfile_0))
        (set! _inputAutomationActionInterface (GenericInputAutomationAction.jnew_0))
        (jreturn (GenericInputAutomationWorker.jnew_4 _inputAutomationActionInterface _genericProfile (NoMotionRectangleConstraints.jnew_0) (NoImageComparatorConstraints.jnew_0))))))))
(define (GenericModuleFactory.jclassValue) GenericModuleFactory%)
(JR.registerType "GenericModuleFactory" GenericModuleFactory%)

(JR.registerClass! GenericModuleFactory% AbstractInputAutomationFactory% #f)

(define GenericModuleFactory.jcell_NAME 'jnone)
(define (GenericModuleFactory.jstatic_NAME)
  (JR.clinitChain AbstractInputAutomationFactory%)
  (when (eq? GenericModuleFactory.jcell_NAME 'jnone) (set! GenericModuleFactory.jcell_NAME (JR.concat "Generic" (InputAutomationModuleData.jstatic_MODULE_NAME_END))))
  GenericModuleFactory.jcell_NAME)
(define (GenericModuleFactory.jsetstatic_NAME value)
  (JR.clinitChain AbstractInputAutomationFactory%) (set! GenericModuleFactory.jcell_NAME value))

(define (GenericModuleFactory.jinit_0 this)
  (AbstractInputAutomationFactory.jinit_2 this (GenericModuleFactory.jstatic_NAME) (GenericModuleConfigurationJPanel.jnew_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (GenericModuleFactory.jnew_0)
  (JR.clinitChain AbstractInputAutomationFactory%)
  (define this (new GenericModuleFactory% [jclass "GenericModuleFactory"]))
  (GenericModuleFactory.jinit_0 this)
  this)



