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
;; package org.allbinary.input.automation.module.game

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/awt/Rectangle.rkt"
  "../../../../../../org/allbinary/input/automation/module/InputAutomationActionInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/input/automation/module/InputAutomationActionInterface.rkt"))

(define BasicGameInputAutomationActionInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.game.BasicGameInputAutomationActionInterface")
    (define/public (jm_attack_1 _rectangle)
      (raise (JR.newException "AbstractMethodError" "attack")))
    (define/public (jm_target_1 _rectangle)
      (raise (JR.newException "AbstractMethodError" "target")))))
(define (BasicGameInputAutomationActionInterface.jclassValue) BasicGameInputAutomationActionInterface%)
(JR.registerType "BasicGameInputAutomationActionInterface" BasicGameInputAutomationActionInterface%)

(define (BasicGameInputAutomationActionInterface.jinit_0 this)
  (void))
(define (BasicGameInputAutomationActionInterface.jnew_0)
  (define this (new BasicGameInputAutomationActionInterface% [jclass "BasicGameInputAutomationActionInterface"]))
  (BasicGameInputAutomationActionInterface.jinit_0 this)
  this)



