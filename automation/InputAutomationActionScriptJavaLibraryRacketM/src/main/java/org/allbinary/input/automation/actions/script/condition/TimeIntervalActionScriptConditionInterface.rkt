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

(define TimeIntervalActionScriptConditionInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionInterface")
    (define/public (jm_getTimeDelayHelper_0)
      (raise (JR.newException "AbstractMethodError" "getTimeDelayHelper")))
    (define/public (jm_log_0)
      (raise (JR.newException "AbstractMethodError" "log")))))
(define (TimeIntervalActionScriptConditionInterface.jclassValue) TimeIntervalActionScriptConditionInterface%)
(JR.registerType "TimeIntervalActionScriptConditionInterface" TimeIntervalActionScriptConditionInterface%)

(define (TimeIntervalActionScriptConditionInterface.jinit_0 this)
  (void))
(define (TimeIntervalActionScriptConditionInterface.jnew_0)
  (define this (new TimeIntervalActionScriptConditionInterface% [jclass "TimeIntervalActionScriptConditionInterface"]))
  (TimeIntervalActionScriptConditionInterface.jinit_0 this)
  this)



