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

(define AlwaysActionScriptConditionData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionData")))
(define (AlwaysActionScriptConditionData.jclassValue) AlwaysActionScriptConditionData%)
(JR.registerType "AlwaysActionScriptConditionData" AlwaysActionScriptConditionData%)

(define AlwaysActionScriptConditionData.jcell_NAME 'jnone)
(define (AlwaysActionScriptConditionData.jstatic_NAME)
  (when (eq? AlwaysActionScriptConditionData.jcell_NAME 'jnone) (set! AlwaysActionScriptConditionData.jcell_NAME "ALWAYS_ACTION_CONDITION_NAME"))
  AlwaysActionScriptConditionData.jcell_NAME)
(define (AlwaysActionScriptConditionData.jsetstatic_NAME value) (set! AlwaysActionScriptConditionData.jcell_NAME value))

(define AlwaysActionScriptConditionData.jcell_IS_ON 'jnone)
(define (AlwaysActionScriptConditionData.jstatic_IS_ON)
  (when (eq? AlwaysActionScriptConditionData.jcell_IS_ON 'jnone) (set! AlwaysActionScriptConditionData.jcell_IS_ON "ALWAYS_ACTION_CONDITION_IS_ON"))
  AlwaysActionScriptConditionData.jcell_IS_ON)
(define (AlwaysActionScriptConditionData.jsetstatic_IS_ON value) (set! AlwaysActionScriptConditionData.jcell_IS_ON value))

(define (AlwaysActionScriptConditionData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (AlwaysActionScriptConditionData.jnew_0)
  (define this (new AlwaysActionScriptConditionData% [jclass "AlwaysActionScriptConditionData"]))
  (AlwaysActionScriptConditionData.jinit_0 this)
  this)



