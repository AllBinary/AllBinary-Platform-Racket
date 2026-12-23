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
;; package org.allbinary.input.automation.module

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define InputAutomationModulesData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.InputAutomationModulesData")))
(define (InputAutomationModulesData.jclassValue) InputAutomationModulesData%)
(JR.registerType "InputAutomationModulesData" InputAutomationModulesData%)

(define InputAutomationModulesData.jcell_NAME 'jnone)
(define (InputAutomationModulesData.jstatic_NAME)
  (when (eq? InputAutomationModulesData.jcell_NAME 'jnone) (set! InputAutomationModulesData.jcell_NAME "INPUT_AUTOMATION_MODULES"))
  InputAutomationModulesData.jcell_NAME)
(define (InputAutomationModulesData.jsetstatic_NAME value) (set! InputAutomationModulesData.jcell_NAME value))

(define (InputAutomationModulesData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (InputAutomationModulesData.jnew_0)
  (define this (new InputAutomationModulesData% [jclass "InputAutomationModulesData"]))
  (InputAutomationModulesData.jinit_0 this)
  this)



