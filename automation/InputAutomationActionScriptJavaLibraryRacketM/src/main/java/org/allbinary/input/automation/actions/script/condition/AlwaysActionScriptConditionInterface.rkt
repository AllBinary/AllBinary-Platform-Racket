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
;; package org.allbinary.input.automation.actions.script.condition

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define AlwaysActionScriptConditionInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionInterface")
    (define/public (jm_setIsOn_1 _isOn)
      (raise (JR.newException "AbstractMethodError" "setIsOn")))
    (define/public (jm_isIsOn_0)
      (raise (JR.newException "AbstractMethodError" "isIsOn")))
    (define/public (jm_log_0)
      (raise (JR.newException "AbstractMethodError" "log")))))
(define (AlwaysActionScriptConditionInterface.jclassValue) AlwaysActionScriptConditionInterface%)
(JR.registerType "AlwaysActionScriptConditionInterface" AlwaysActionScriptConditionInterface%)

(define (AlwaysActionScriptConditionInterface.jinit_0 this)
  (void))
(define (AlwaysActionScriptConditionInterface.jnew_0)
  (define this (new AlwaysActionScriptConditionInterface% [jclass "AlwaysActionScriptConditionInterface"]))
  (AlwaysActionScriptConditionInterface.jinit_0 this)
  this)



