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
  "../../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../../org/allbinary/input/automation/actions/script/condition/processors/ProfileActionScriptProcessorInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../../../org/allbinary/input/automation/actions/script/condition/processors/ProfileActionScriptProcessorInterface.rkt"))

(define ProfileActionScriptOutputInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.actions.script.condition.processors.output.ProfileActionScriptOutputInterface")))
(define (ProfileActionScriptOutputInterface.jclassValue) ProfileActionScriptOutputInterface%)
(JR.registerType "ProfileActionScriptOutputInterface" ProfileActionScriptOutputInterface%)

(define (ProfileActionScriptOutputInterface.jinit_0 this)
  (void))
(define (ProfileActionScriptOutputInterface.jnew_0)
  (define this (new ProfileActionScriptOutputInterface% [jclass "ProfileActionScriptOutputInterface"]))
  (ProfileActionScriptOutputInterface.jinit_0 this)
  this)



