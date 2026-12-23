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
;; package org.allbinary.input.automation.actions.script

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define ProfileActionScriptNodeInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.ProfileActionScriptNodeInterface")
    (define/public (jm_addCondition_1 _profileActionConditionInterface)
      (raise (JR.newException "AbstractMethodError" "addCondition")))
    (define/public (jm_removeCondition_1 _profileActionConditionInterface)
      (raise (JR.newException "AbstractMethodError" "removeCondition")))))
(define (ProfileActionScriptNodeInterface.jclassValue) ProfileActionScriptNodeInterface%)
(JR.registerType "ProfileActionScriptNodeInterface" ProfileActionScriptNodeInterface%)

(define (ProfileActionScriptNodeInterface.jinit_0 this)
  (void))
(define (ProfileActionScriptNodeInterface.jnew_0)
  (define this (new ProfileActionScriptNodeInterface% [jclass "ProfileActionScriptNodeInterface"]))
  (ProfileActionScriptNodeInterface.jinit_0 this)
  this)



