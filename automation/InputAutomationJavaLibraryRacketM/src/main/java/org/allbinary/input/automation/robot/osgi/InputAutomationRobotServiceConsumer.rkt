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
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/osgi/service/InputAutomationServiceConsumer.rkt")
(lazy-require ["./InputAutomationRobotOSGIServiceVisitor.rkt" (InputAutomationRobotOSGIServiceVisitor.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/osgi/service/InputAutomationServiceConsumer.rkt"))

(define InputAutomationRobotServiceConsumer%
  (class InputAutomationServiceConsumer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.robot.osgi.InputAutomationRobotServiceConsumer")))
(define (InputAutomationRobotServiceConsumer.jclassValue) InputAutomationRobotServiceConsumer%)
(JR.registerType "InputAutomationRobotServiceConsumer" InputAutomationRobotServiceConsumer%)

(JR.registerClass! InputAutomationRobotServiceConsumer% InputAutomationServiceConsumer% #f)

(define (InputAutomationRobotServiceConsumer.jinit_1 this _bundleContext)
  (InputAutomationServiceConsumer.jinit_3 this "bundle.input.automation.robot.InputAutomationRobotServiceInterface" _bundleContext (InputAutomationRobotOSGIServiceVisitor.jnew_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (InputAutomationRobotServiceConsumer.jnew_1 _bundleContext)
  (JR.clinitChain InputAutomationServiceConsumer%)
  (define this (new InputAutomationRobotServiceConsumer% [jclass "InputAutomationRobotServiceConsumer"]))
  (InputAutomationRobotServiceConsumer.jinit_1 this _bundleContext)
  this)



