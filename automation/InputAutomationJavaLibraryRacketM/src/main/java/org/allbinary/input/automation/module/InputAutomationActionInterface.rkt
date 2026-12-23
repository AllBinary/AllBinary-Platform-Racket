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

(define InputAutomationActionInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.InputAutomationActionInterface")))
(define (InputAutomationActionInterface.jclassValue) InputAutomationActionInterface%)
(JR.registerType "InputAutomationActionInterface" InputAutomationActionInterface%)

(define (InputAutomationActionInterface.jinit_0 this)
  (void))
(define (InputAutomationActionInterface.jnew_0)
  (define this (new InputAutomationActionInterface% [jclass "InputAutomationActionInterface"]))
  (InputAutomationActionInterface.jinit_0 this)
  this)



