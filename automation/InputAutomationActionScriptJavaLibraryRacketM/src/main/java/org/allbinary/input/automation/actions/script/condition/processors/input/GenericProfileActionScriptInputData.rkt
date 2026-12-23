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
;; package org.allbinary.input.automation.actions.script.condition.processors.input

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GenericProfileActionScriptInputData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.processors.input.GenericProfileActionScriptInputData")))
(define (GenericProfileActionScriptInputData.jclassValue) GenericProfileActionScriptInputData%)
(JR.registerType "GenericProfileActionScriptInputData" GenericProfileActionScriptInputData%)

(define GenericProfileActionScriptInputData.jcell_NAME 'jnone)
(define (GenericProfileActionScriptInputData.jstatic_NAME)
  (when (eq? GenericProfileActionScriptInputData.jcell_NAME 'jnone) (set! GenericProfileActionScriptInputData.jcell_NAME "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_NAME"))
  GenericProfileActionScriptInputData.jcell_NAME)
(define (GenericProfileActionScriptInputData.jsetstatic_NAME value) (set! GenericProfileActionScriptInputData.jcell_NAME value))

(define GenericProfileActionScriptInputData.jcell_TYPE 'jnone)
(define (GenericProfileActionScriptInputData.jstatic_TYPE)
  (when (eq? GenericProfileActionScriptInputData.jcell_TYPE 'jnone) (set! GenericProfileActionScriptInputData.jcell_TYPE "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_TYPE"))
  GenericProfileActionScriptInputData.jcell_TYPE)
(define (GenericProfileActionScriptInputData.jsetstatic_TYPE value) (set! GenericProfileActionScriptInputData.jcell_TYPE value))

(define GenericProfileActionScriptInputData.jcell_DELAY 'jnone)
(define (GenericProfileActionScriptInputData.jstatic_DELAY)
  (when (eq? GenericProfileActionScriptInputData.jcell_DELAY 'jnone) (set! GenericProfileActionScriptInputData.jcell_DELAY "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_DELAY"))
  GenericProfileActionScriptInputData.jcell_DELAY)
(define (GenericProfileActionScriptInputData.jsetstatic_DELAY value) (set! GenericProfileActionScriptInputData.jcell_DELAY value))

(define (GenericProfileActionScriptInputData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (GenericProfileActionScriptInputData.jnew_0)
  (define this (new GenericProfileActionScriptInputData% [jclass "GenericProfileActionScriptInputData"]))
  (GenericProfileActionScriptInputData.jinit_0 this)
  this)



