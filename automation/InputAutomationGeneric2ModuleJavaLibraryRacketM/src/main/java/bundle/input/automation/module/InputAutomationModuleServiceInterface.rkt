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
;; package bundle.input.automation.module

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/osgi/OSGIServiceInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/osgi/OSGIServiceInterface.rkt"))

(define InputAutomationModuleServiceInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "bundle.input.automation.module.InputAutomationModuleServiceInterface")
    (define/public (jm_getInputAutomationModuleInterfaceArray_0)
      (raise (JR.newException "AbstractMethodError" "getInputAutomationModuleInterfaceArray")))))
(define (InputAutomationModuleServiceInterface.jclassValue) InputAutomationModuleServiceInterface%)
(JR.registerType "InputAutomationModuleServiceInterface" InputAutomationModuleServiceInterface%)

(define (InputAutomationModuleServiceInterface.jinit_0 this)
  (void))
(define (InputAutomationModuleServiceInterface.jnew_0)
  (define this (new InputAutomationModuleServiceInterface% [jclass "InputAutomationModuleServiceInterface"]))
  (InputAutomationModuleServiceInterface.jinit_0 this)
  this)



