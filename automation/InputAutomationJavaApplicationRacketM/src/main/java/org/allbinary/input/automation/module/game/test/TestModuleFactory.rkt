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
;; package org.allbinary.input.automation.module.game.test

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../org/allbinary/input/automation/module/AbstractInputAutomationFactory.rkt")
(lazy-require ["../../../../../../../org/allbinary/input/automation/module/InputAutomationModuleData.rkt" (InputAutomationModuleData.jstatic_MODULE_NAME_END)])
(lazy-require ["../../../../../../../org/allbinary/input/automation/module/configuration/BlankModuleConfigurationJPanel.rkt" (BlankModuleConfigurationJPanel.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/input/automation/module/AbstractInputAutomationFactory.rkt"))

(define TestModuleFactory%
  (class AbstractInputAutomationFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.game.test.TestModuleFactory")
    (field [f_blankModuleConfigurationJPanel JR.null])
    (define/override (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (TestModuleFactory.jstatic_NAME)))))
    (define/override (jm_getConfigurationJPanel_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_blankModuleConfigurationJPanel this)))))
    (define/override (jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))))
(define (TestModuleFactory.jclassValue) TestModuleFactory%)
(JR.registerType "TestModuleFactory" TestModuleFactory%)

(JR.registerClass! TestModuleFactory% AbstractInputAutomationFactory% #f)

(define TestModuleFactory.jcell_NAME 'jnone)
(define (TestModuleFactory.jstatic_NAME)
  (JR.clinitChain AbstractInputAutomationFactory%)
  (when (eq? TestModuleFactory.jcell_NAME 'jnone) (set! TestModuleFactory.jcell_NAME (JR.concat "Test New Game" (InputAutomationModuleData.jstatic_MODULE_NAME_END))))
  TestModuleFactory.jcell_NAME)
(define (TestModuleFactory.jsetstatic_NAME value)
  (JR.clinitChain AbstractInputAutomationFactory%) (set! TestModuleFactory.jcell_NAME value))

(define (TestModuleFactory.jinit_0 this)
  (AbstractInputAutomationFactory.jinit_2 this (TestModuleFactory.jstatic_NAME) (BlankModuleConfigurationJPanel.jnew_0))
    
    (let ()
      (let/ec jreturn
        (void))))
(define (TestModuleFactory.jnew_0)
  (JR.clinitChain AbstractInputAutomationFactory%)
  (define this (new TestModuleFactory% [jclass "TestModuleFactory"]))
  (TestModuleFactory.jinit_0 this)
  this)



