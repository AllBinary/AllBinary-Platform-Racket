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
;; package org.allbinary.input.automation.module.osgi

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/osgi/service/InputAutomationServiceConsumer.rkt")
(lazy-require ["./InputAutomationModuleOSGIServiceVisitor.rkt" (InputAutomationModuleOSGIServiceVisitor.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/osgi/service/InputAutomationServiceConsumer.rkt"))

(define InputAutomationModuleServiceConsumer%
  (class InputAutomationServiceConsumer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.osgi.InputAutomationModuleServiceConsumer")))
(define (InputAutomationModuleServiceConsumer.jclassValue) InputAutomationModuleServiceConsumer%)
(JR.registerType "InputAutomationModuleServiceConsumer" InputAutomationModuleServiceConsumer%)

(JR.registerClass! InputAutomationModuleServiceConsumer% InputAutomationServiceConsumer% #f)

(define (InputAutomationModuleServiceConsumer.jinit_1 this _bundleContext)
  (InputAutomationServiceConsumer.jinit_3 this "bundle.input.automation.module.InputAutomationModuleServiceInterface" _bundleContext (InputAutomationModuleOSGIServiceVisitor.jnew_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (InputAutomationModuleServiceConsumer.jnew_1 _bundleContext)
  (JR.clinitChain InputAutomationServiceConsumer%)
  (define this (new InputAutomationModuleServiceConsumer% [jclass "InputAutomationModuleServiceConsumer"]))
  (InputAutomationModuleServiceConsumer.jinit_1 this _bundleContext)
  this)



