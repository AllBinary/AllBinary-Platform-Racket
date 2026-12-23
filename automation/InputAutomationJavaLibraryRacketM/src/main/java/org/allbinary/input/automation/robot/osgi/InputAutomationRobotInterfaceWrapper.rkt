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

(define InputAutomationRobotInterfaceWrapper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.robot.osgi.InputAutomationRobotInterfaceWrapper")
    (field [f_inputRobotInterface JR.null])
    (define/public (jm_getInputRobotInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_inputRobotInterface this)))))
    (define/public (jm_setInputRobotInterface_1 _inputRobotInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_inputRobotInterface this _inputRobotInterface))))))
(define (InputAutomationRobotInterfaceWrapper.jclassValue) InputAutomationRobotInterfaceWrapper%)
(JR.registerType "InputAutomationRobotInterfaceWrapper" InputAutomationRobotInterfaceWrapper%)

(define (InputAutomationRobotInterfaceWrapper.jinit_1 this _inputRobotInterface)
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setInputRobotInterface_1 _inputRobotInterface))))
(define (InputAutomationRobotInterfaceWrapper.jnew_1 _inputRobotInterface)
  (define this (new InputAutomationRobotInterfaceWrapper% [jclass "InputAutomationRobotInterfaceWrapper"]))
  (InputAutomationRobotInterfaceWrapper.jinit_1 this _inputRobotInterface)
  this)



