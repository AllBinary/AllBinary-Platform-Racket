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
;; package bundle.input.automation.robot

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define InputAutomationRobotChangeListener%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "bundle.input.automation.robot.InputAutomationRobotChangeListener")
    (define/public (jm_onAdd_1 _inputAutomationRobotChangeEvent)
      (raise (JR.newException "AbstractMethodError" "onAdd")))
    (define/public (jm_onRemove_1 _inputAutomationRobotChangeEvent)
      (raise (JR.newException "AbstractMethodError" "onRemove")))))
(define (InputAutomationRobotChangeListener.jclassValue) InputAutomationRobotChangeListener%)
(JR.registerType "InputAutomationRobotChangeListener" InputAutomationRobotChangeListener%)

(define (InputAutomationRobotChangeListener.jinit_0 this)
  (void))
(define (InputAutomationRobotChangeListener.jnew_0)
  (define this (new InputAutomationRobotChangeListener% [jclass "InputAutomationRobotChangeListener"]))
  (InputAutomationRobotChangeListener.jinit_0 this)
  this)



