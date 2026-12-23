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

(define InputAutomationModuleData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.InputAutomationModuleData")))
(define (InputAutomationModuleData.jclassValue) InputAutomationModuleData%)
(JR.registerType "InputAutomationModuleData" InputAutomationModuleData%)

(define InputAutomationModuleData.jcell_NAME 'jnone)
(define (InputAutomationModuleData.jstatic_NAME)
  (when (eq? InputAutomationModuleData.jcell_NAME 'jnone) (set! InputAutomationModuleData.jcell_NAME "INPUT_AUTOMATION_MODULE"))
  InputAutomationModuleData.jcell_NAME)
(define (InputAutomationModuleData.jsetstatic_NAME value) (set! InputAutomationModuleData.jcell_NAME value))

(define InputAutomationModuleData.jcell_MODULE_NAME_END 'jnone)
(define (InputAutomationModuleData.jstatic_MODULE_NAME_END)
  (when (eq? InputAutomationModuleData.jcell_MODULE_NAME_END 'jnone) (set! InputAutomationModuleData.jcell_MODULE_NAME_END " Module"))
  InputAutomationModuleData.jcell_MODULE_NAME_END)
(define (InputAutomationModuleData.jsetstatic_MODULE_NAME_END value) (set! InputAutomationModuleData.jcell_MODULE_NAME_END value))

(define (InputAutomationModuleData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (InputAutomationModuleData.jnew_0)
  (define this (new InputAutomationModuleData% [jclass "InputAutomationModuleData"]))
  (InputAutomationModuleData.jinit_0 this)
  this)



