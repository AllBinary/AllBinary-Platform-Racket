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

(define NewInputAutomationModulesData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.NewInputAutomationModulesData")))
(define (NewInputAutomationModulesData.jclassValue) NewInputAutomationModulesData%)
(JR.registerType "NewInputAutomationModulesData" NewInputAutomationModulesData%)

(define NewInputAutomationModulesData.jcell_NAME 'jnone)
(define (NewInputAutomationModulesData.jstatic_NAME)
  (when (eq? NewInputAutomationModulesData.jcell_NAME 'jnone) (set! NewInputAutomationModulesData.jcell_NAME "NEW_INPUT_AUTOMATION_MODULES"))
  NewInputAutomationModulesData.jcell_NAME)
(define (NewInputAutomationModulesData.jsetstatic_NAME value) (set! NewInputAutomationModulesData.jcell_NAME value))

(define (NewInputAutomationModulesData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (NewInputAutomationModulesData.jnew_0)
  (define this (new NewInputAutomationModulesData% [jclass "NewInputAutomationModulesData"]))
  (NewInputAutomationModulesData.jinit_0 this)
  this)



