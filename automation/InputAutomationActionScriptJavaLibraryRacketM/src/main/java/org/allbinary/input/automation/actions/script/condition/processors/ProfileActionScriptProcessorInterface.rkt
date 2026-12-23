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
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "../../../../../../../../org/allbinary/input/automation/actions/script/ProfileActionScriptItemInterface.rkt"
  "../../../../../../../../org/allbinary/input/automation/actions/script/condition/CustomTreeNodeInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/input/automation/actions/script/condition/CustomTreeNodeInterface.rkt"))
(provide (all-from-out "../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))
(provide (all-from-out "../../../../../../../../org/allbinary/input/automation/actions/script/ProfileActionScriptItemInterface.rkt"))

(define ProfileActionScriptProcessorInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.processors.ProfileActionScriptProcessorInterface")))
(define (ProfileActionScriptProcessorInterface.jclassValue) ProfileActionScriptProcessorInterface%)
(JR.registerType "ProfileActionScriptProcessorInterface" ProfileActionScriptProcessorInterface%)

(define (ProfileActionScriptProcessorInterface.jinit_0 this)
  (void))
(define (ProfileActionScriptProcessorInterface.jnew_0)
  (define this (new ProfileActionScriptProcessorInterface% [jclass "ProfileActionScriptProcessorInterface"]))
  (ProfileActionScriptProcessorInterface.jinit_0 this)
  this)



