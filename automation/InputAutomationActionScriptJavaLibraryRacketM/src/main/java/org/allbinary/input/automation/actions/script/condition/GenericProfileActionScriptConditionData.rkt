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

(define GenericProfileActionScriptConditionData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.GenericProfileActionScriptConditionData")))
(define (GenericProfileActionScriptConditionData.jclassValue) GenericProfileActionScriptConditionData%)
(JR.registerType "GenericProfileActionScriptConditionData" GenericProfileActionScriptConditionData%)

(define GenericProfileActionScriptConditionData.jcell_NAME 'jnone)
(define (GenericProfileActionScriptConditionData.jstatic_NAME)
  (when (eq? GenericProfileActionScriptConditionData.jcell_NAME 'jnone) (set! GenericProfileActionScriptConditionData.jcell_NAME "GENERIC_CONFIGURATION_PROFILE_ACTION_IF_NAME"))
  GenericProfileActionScriptConditionData.jcell_NAME)
(define (GenericProfileActionScriptConditionData.jsetstatic_NAME value) (set! GenericProfileActionScriptConditionData.jcell_NAME value))

(define (GenericProfileActionScriptConditionData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (GenericProfileActionScriptConditionData.jnew_0)
  (define this (new GenericProfileActionScriptConditionData% [jclass "GenericProfileActionScriptConditionData"]))
  (GenericProfileActionScriptConditionData.jinit_0 this)
  this)



