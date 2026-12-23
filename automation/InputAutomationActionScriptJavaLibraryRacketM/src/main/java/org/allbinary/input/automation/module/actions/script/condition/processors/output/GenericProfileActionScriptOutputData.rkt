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
;; package org.allbinary.input.automation.module.actions.script.condition.processors.output

(require racket/class racket/lazy-require
  "../../../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GenericProfileActionScriptOutputData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.actions.script.condition.processors.output.GenericProfileActionScriptOutputData")))
(define (GenericProfileActionScriptOutputData.jclassValue) GenericProfileActionScriptOutputData%)
(JR.registerType "GenericProfileActionScriptOutputData" GenericProfileActionScriptOutputData%)

(define GenericProfileActionScriptOutputData.jcell_NAME 'jnone)
(define (GenericProfileActionScriptOutputData.jstatic_NAME)
  (when (eq? GenericProfileActionScriptOutputData.jcell_NAME 'jnone) (set! GenericProfileActionScriptOutputData.jcell_NAME "GENERIC_CONFIGURATION_PROFILE_ACTION_OUTPUT_NAME"))
  GenericProfileActionScriptOutputData.jcell_NAME)
(define (GenericProfileActionScriptOutputData.jsetstatic_NAME value) (set! GenericProfileActionScriptOutputData.jcell_NAME value))

(define GenericProfileActionScriptOutputData.jcell_TYPE 'jnone)
(define (GenericProfileActionScriptOutputData.jstatic_TYPE)
  (when (eq? GenericProfileActionScriptOutputData.jcell_TYPE 'jnone) (set! GenericProfileActionScriptOutputData.jcell_TYPE "GENERIC_CONFIGURATION_PROFILE_ACTION_OUTPUT_TYPE"))
  GenericProfileActionScriptOutputData.jcell_TYPE)
(define (GenericProfileActionScriptOutputData.jsetstatic_TYPE value) (set! GenericProfileActionScriptOutputData.jcell_TYPE value))

(define (GenericProfileActionScriptOutputData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (GenericProfileActionScriptOutputData.jnew_0)
  (define this (new GenericProfileActionScriptOutputData% [jclass "GenericProfileActionScriptOutputData"]))
  (GenericProfileActionScriptOutputData.jinit_0 this)
  this)



