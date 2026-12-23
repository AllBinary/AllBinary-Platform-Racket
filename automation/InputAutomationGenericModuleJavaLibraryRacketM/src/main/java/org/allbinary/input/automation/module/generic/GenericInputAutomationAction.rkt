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
  "../../../../../../org/allbinary/input/automation/module/InputAutomationActionInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/input/automation/module/InputAutomationActionInterface.rkt"))

(define GenericInputAutomationAction%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.generic.GenericInputAutomationAction")
    (define/public (jm_test_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getInputRobotInterfaceArray_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))))
(define (GenericInputAutomationAction.jclassValue) GenericInputAutomationAction%)
(JR.registerType "GenericInputAutomationAction" GenericInputAutomationAction%)

(define (GenericInputAutomationAction.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (GenericInputAutomationAction.jnew_0)
  (define this (new GenericInputAutomationAction% [jclass "GenericInputAutomationAction"]))
  (GenericInputAutomationAction.jinit_0 this)
  this)



