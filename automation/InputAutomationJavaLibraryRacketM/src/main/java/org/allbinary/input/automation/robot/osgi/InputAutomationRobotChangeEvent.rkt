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
(provide (all-defined-out))

(define InputAutomationRobotChangeEvent%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.robot.osgi.InputAutomationRobotChangeEvent")
    (field [f_inputAutomationRobotInterfaceWrapper JR.null])
    (define/public (jm_getInputAutomationRobotInterfaceWrapper_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_inputAutomationRobotInterfaceWrapper this)))))
    (define/public (jm_setInputAutomationRobotInterfaceWrapper_1 _inputAutomationRobotInterfaceWrapper)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_inputAutomationRobotInterfaceWrapper this _inputAutomationRobotInterfaceWrapper))))))
(define (InputAutomationRobotChangeEvent.jclassValue) InputAutomationRobotChangeEvent%)
(JR.registerType "InputAutomationRobotChangeEvent" InputAutomationRobotChangeEvent%)

(define (InputAutomationRobotChangeEvent.jinit_1 this _inputAutomationRobotInterfaceWrapper)
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setInputAutomationRobotInterfaceWrapper_1 _inputAutomationRobotInterfaceWrapper))))
(define (InputAutomationRobotChangeEvent.jnew_1 _inputAutomationRobotInterfaceWrapper)
  (define this (new InputAutomationRobotChangeEvent% [jclass "InputAutomationRobotChangeEvent"]))
  (InputAutomationRobotChangeEvent.jinit_1 this _inputAutomationRobotInterfaceWrapper)
  this)



