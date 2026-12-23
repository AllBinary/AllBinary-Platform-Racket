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
;; package org.allbinary.input.automation

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define InputAutomationData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.InputAutomationData")))
(define (InputAutomationData.jclassValue) InputAutomationData%)
(JR.registerType "InputAutomationData" InputAutomationData%)

(define InputAutomationData.jcell_NAME 'jnone)
(define (InputAutomationData.jstatic_NAME)
  (when (eq? InputAutomationData.jcell_NAME 'jnone) (set! InputAutomationData.jcell_NAME "INPUT_AUTOMATION"))
  InputAutomationData.jcell_NAME)
(define (InputAutomationData.jsetstatic_NAME value) (set! InputAutomationData.jcell_NAME value))

(define InputAutomationData.jcell_INSTALLATION 'jnone)
(define (InputAutomationData.jstatic_INSTALLATION)
  (when (eq? InputAutomationData.jcell_INSTALLATION 'jnone) (set! InputAutomationData.jcell_INSTALLATION "INPUT_AUTOMATION_INSTALLATION"))
  InputAutomationData.jcell_INSTALLATION)
(define (InputAutomationData.jsetstatic_INSTALLATION value) (set! InputAutomationData.jcell_INSTALLATION value))

(define (InputAutomationData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (InputAutomationData.jnew_0)
  (define this (new InputAutomationData% [jclass "InputAutomationData"]))
  (InputAutomationData.jinit_0 this)
  this)



