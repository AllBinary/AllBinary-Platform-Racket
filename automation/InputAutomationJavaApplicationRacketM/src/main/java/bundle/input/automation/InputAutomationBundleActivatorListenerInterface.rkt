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
;; package bundle.input.automation

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define InputAutomationBundleActivatorListenerInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "bundle.input.automation.InputAutomationBundleActivatorListenerInterface")
    (define/public (jm_registerAsService_0)
      (raise (JR.newException "AbstractMethodError" "registerAsService")))
    (define/public (jm_useServices_0)
      (raise (JR.newException "AbstractMethodError" "useServices")))))
(define (InputAutomationBundleActivatorListenerInterface.jclassValue) InputAutomationBundleActivatorListenerInterface%)
(JR.registerType "InputAutomationBundleActivatorListenerInterface" InputAutomationBundleActivatorListenerInterface%)

(define (InputAutomationBundleActivatorListenerInterface.jinit_0 this)
  (void))
(define (InputAutomationBundleActivatorListenerInterface.jnew_0)
  (define this (new InputAutomationBundleActivatorListenerInterface% [jclass "InputAutomationBundleActivatorListenerInterface"]))
  (InputAutomationBundleActivatorListenerInterface.jinit_0 this)
  this)



