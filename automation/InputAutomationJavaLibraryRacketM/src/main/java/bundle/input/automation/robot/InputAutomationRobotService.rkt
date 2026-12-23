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
  "../../../../allbinary_java.rkt"
  "./InputAutomationRobotServiceInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./InputAutomationRobotServiceInterface.rkt"))

(define InputAutomationRobotService%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "bundle.input.automation.robot.InputAutomationRobotService")
    (field [f_inputRobotInterfaceArray JR.null])
    (define/public (jm_getInputRobotInterfaceArray_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_inputRobotInterfaceArray this)))))
    (define/public (jm_setInputRobotInterfaceArray_1 _inputRobotInterfaceArray)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_inputRobotInterfaceArray this _inputRobotInterfaceArray))))))
(define (InputAutomationRobotService.jclassValue) InputAutomationRobotService%)
(JR.registerType "InputAutomationRobotService" InputAutomationRobotService%)

(define (InputAutomationRobotService.jinit_1 this _inputRobotInterfaceArray)
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setInputRobotInterfaceArray_1 _inputRobotInterfaceArray))))
(define (InputAutomationRobotService.jnew_1 _inputRobotInterfaceArray)
  (define this (new InputAutomationRobotService% [jclass "InputAutomationRobotService"]))
  (InputAutomationRobotService.jinit_1 this _inputRobotInterfaceArray)
  this)



