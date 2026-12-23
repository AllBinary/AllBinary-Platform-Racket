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
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../org/allbinary/input/automation/actions/script/ProfileActionScriptItemInterface.rkt"
  "../../../../../../../org/allbinary/input/automation/actions/script/ProfileActionScriptNodeInterface.rkt"
  "../../../../../../../java/lang/Long.rkt"
  "./CustomTreeNodeInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/input/automation/actions/script/ProfileActionScriptNodeInterface.rkt"))
(provide (all-from-out "./CustomTreeNodeInterface.rkt"))
(provide (all-from-out "../../../../../../../org/allbinary/input/automation/actions/script/ProfileActionScriptItemInterface.rkt"))

(define ProfileActionScriptConditionInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionInterface")
    (define/public (jm_addProcessor_1 _profileActionProcessorInterface)
      (raise (JR.newException "AbstractMethodError" "addProcessor")))
    (define/public (jm_removeProcessor_1 _profileActionProcessorInterface)
      (raise (JR.newException "AbstractMethodError" "removeProcessor")))
    (define/public (jm_shouldProcess_1 _frame)
      (raise (JR.newException "AbstractMethodError" "shouldProcess")))))
(define (ProfileActionScriptConditionInterface.jclassValue) ProfileActionScriptConditionInterface%)
(JR.registerType "ProfileActionScriptConditionInterface" ProfileActionScriptConditionInterface%)

(define (ProfileActionScriptConditionInterface.jinit_0 this)
  (void))
(define (ProfileActionScriptConditionInterface.jnew_0)
  (define this (new ProfileActionScriptConditionInterface% [jclass "ProfileActionScriptConditionInterface"]))
  (ProfileActionScriptConditionInterface.jinit_0 this)
  this)



