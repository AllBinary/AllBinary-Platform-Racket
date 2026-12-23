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
;; package org.allbinary.input.automation.actions.script.condition.processors

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GenericProfileActionScriptProcessorData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.processors.GenericProfileActionScriptProcessorData")))
(define (GenericProfileActionScriptProcessorData.jclassValue) GenericProfileActionScriptProcessorData%)
(JR.registerType "GenericProfileActionScriptProcessorData" GenericProfileActionScriptProcessorData%)

(define GenericProfileActionScriptProcessorData.jcell_NAME 'jnone)
(define (GenericProfileActionScriptProcessorData.jstatic_NAME)
  (when (eq? GenericProfileActionScriptProcessorData.jcell_NAME 'jnone) (set! GenericProfileActionScriptProcessorData.jcell_NAME "GENERIC_CONFIGURATION_PROFILE_ACTION_PROCESSOR_NAME"))
  GenericProfileActionScriptProcessorData.jcell_NAME)
(define (GenericProfileActionScriptProcessorData.jsetstatic_NAME value) (set! GenericProfileActionScriptProcessorData.jcell_NAME value))

(define (GenericProfileActionScriptProcessorData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (GenericProfileActionScriptProcessorData.jnew_0)
  (define this (new GenericProfileActionScriptProcessorData% [jclass "GenericProfileActionScriptProcessorData"]))
  (GenericProfileActionScriptProcessorData.jinit_0 this)
  this)



