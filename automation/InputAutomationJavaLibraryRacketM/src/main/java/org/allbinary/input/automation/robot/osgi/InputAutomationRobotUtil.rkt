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
;; package org.allbinary.input.automation.robot.osgi

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["./InputAutomationRobotInterfaceWrapper.rkt" (InputAutomationRobotInterfaceWrapper.jnew_1)])
(lazy-require ["./InputAutomationRobotChangeEvent.rkt" (InputAutomationRobotChangeEvent.jnew_1)])
(provide (all-defined-out))

(define InputAutomationRobotUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.robot.osgi.InputAutomationRobotUtil")))
(define (InputAutomationRobotUtil.jclassValue) InputAutomationRobotUtil%)
(JR.registerType "InputAutomationRobotUtil" InputAutomationRobotUtil%)

(define (InputAutomationRobotUtil.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (InputAutomationRobotUtil.jnew_0)
  (define this (new InputAutomationRobotUtil% [jclass "InputAutomationRobotUtil"]))
  (InputAutomationRobotUtil.jinit_0 this)
  this)

(define (InputAutomationRobotUtil.jm_getChangeEvent_1 _inputRobotInterface)
    (let ([_inputAutomationRobotInterfaceWrapper JR.null][_inputAutomationRobotChangeEvent JR.null])
      (let/ec jreturn
        (set! _inputAutomationRobotInterfaceWrapper (InputAutomationRobotInterfaceWrapper.jnew_1 _inputRobotInterface))
        (set! _inputAutomationRobotChangeEvent (InputAutomationRobotChangeEvent.jnew_1 _inputAutomationRobotInterfaceWrapper))
        (jreturn _inputAutomationRobotChangeEvent))))



