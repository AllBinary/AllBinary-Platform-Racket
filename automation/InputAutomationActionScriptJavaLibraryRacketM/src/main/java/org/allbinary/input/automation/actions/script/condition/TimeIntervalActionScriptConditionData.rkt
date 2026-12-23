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

(define TimeIntervalActionScriptConditionData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionData")))
(define (TimeIntervalActionScriptConditionData.jclassValue) TimeIntervalActionScriptConditionData%)
(JR.registerType "TimeIntervalActionScriptConditionData" TimeIntervalActionScriptConditionData%)

(define TimeIntervalActionScriptConditionData.jcell_NAME 'jnone)
(define (TimeIntervalActionScriptConditionData.jstatic_NAME)
  (when (eq? TimeIntervalActionScriptConditionData.jcell_NAME 'jnone) (set! TimeIntervalActionScriptConditionData.jcell_NAME "TIME_INTERVAL_ACTION_CONDITION_NAME"))
  TimeIntervalActionScriptConditionData.jcell_NAME)
(define (TimeIntervalActionScriptConditionData.jsetstatic_NAME value) (set! TimeIntervalActionScriptConditionData.jcell_NAME value))

(define TimeIntervalActionScriptConditionData.jcell_TIME 'jnone)
(define (TimeIntervalActionScriptConditionData.jstatic_TIME)
  (when (eq? TimeIntervalActionScriptConditionData.jcell_TIME 'jnone) (set! TimeIntervalActionScriptConditionData.jcell_TIME "TIME_INTERVAL_ACTION_CONDITION_TIME"))
  TimeIntervalActionScriptConditionData.jcell_TIME)
(define (TimeIntervalActionScriptConditionData.jsetstatic_TIME value) (set! TimeIntervalActionScriptConditionData.jcell_TIME value))

(define (TimeIntervalActionScriptConditionData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (TimeIntervalActionScriptConditionData.jnew_0)
  (define this (new TimeIntervalActionScriptConditionData% [jclass "TimeIntervalActionScriptConditionData"]))
  (TimeIntervalActionScriptConditionData.jinit_0 this)
  this)



