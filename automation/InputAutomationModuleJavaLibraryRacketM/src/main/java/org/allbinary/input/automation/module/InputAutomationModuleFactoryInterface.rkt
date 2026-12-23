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
;; package org.allbinary.input.automation.module

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define InputAutomationModuleFactoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface")
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_getConfigurationJPanel_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_getHelpSet_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))))
(define (InputAutomationModuleFactoryInterface.jclassValue) InputAutomationModuleFactoryInterface%)
(JR.registerType "InputAutomationModuleFactoryInterface" InputAutomationModuleFactoryInterface%)

(define (InputAutomationModuleFactoryInterface.jinit_0 this)
  (void))
(define (InputAutomationModuleFactoryInterface.jnew_0)
  (define this (new InputAutomationModuleFactoryInterface% [jclass "InputAutomationModuleFactoryInterface"]))
  (InputAutomationModuleFactoryInterface.jinit_0 this)
  this)



