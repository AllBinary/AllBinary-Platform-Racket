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
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../org/allbinary/input/automation/actions/script/condition/processors/ProfileActionScriptProcessorInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../../org/allbinary/input/automation/actions/script/condition/processors/ProfileActionScriptProcessorInterface.rkt"))

(define ProfileActionScriptInputInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.actions.script.condition.processors.input.ProfileActionScriptInputInterface")
    (define/public (jm_setInputRobotInterface_1 _inputRobotInterface)
      (raise (JR.newException "AbstractMethodError" "setInputRobotInterface")))
    (define/public (jm_getInputRobotInterface_0)
      (raise (JR.newException "AbstractMethodError" "getInputRobotInterface")))
    (define/public (jm_getTime_0)
      (raise (JR.newException "AbstractMethodError" "getTime")))
    (define/public (jm_setTime_1 _time)
      (raise (JR.newException "AbstractMethodError" "setTime")))))
(define (ProfileActionScriptInputInterface.jclassValue) ProfileActionScriptInputInterface%)
(JR.registerType "ProfileActionScriptInputInterface" ProfileActionScriptInputInterface%)

(define (ProfileActionScriptInputInterface.jinit_0 this)
  (void))
(define (ProfileActionScriptInputInterface.jnew_0)
  (define this (new ProfileActionScriptInputInterface% [jclass "ProfileActionScriptInputInterface"]))
  (ProfileActionScriptInputInterface.jinit_0 this)
  this)



