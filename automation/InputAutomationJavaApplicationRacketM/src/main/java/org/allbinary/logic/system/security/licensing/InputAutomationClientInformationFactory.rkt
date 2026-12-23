#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary.logic.system.security.licensing

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["./InputAutomationClientInformation.rkt" (InputAutomationClientInformation.jnew_0)])
(provide (all-defined-out))

(define InputAutomationClientInformationFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.security.licensing.InputAutomationClientInformationFactory")))
(define (InputAutomationClientInformationFactory.jclassValue) InputAutomationClientInformationFactory%)
(JR.registerType "InputAutomationClientInformationFactory" InputAutomationClientInformationFactory%)

(define InputAutomationClientInformationFactory.jcell_instance 'jnone)
(define (InputAutomationClientInformationFactory.jstatic_instance)
  (when (eq? InputAutomationClientInformationFactory.jcell_instance 'jnone) (set! InputAutomationClientInformationFactory.jcell_instance (InputAutomationClientInformation.jnew_0)))
  InputAutomationClientInformationFactory.jcell_instance)
(define (InputAutomationClientInformationFactory.jsetstatic_instance value) (set! InputAutomationClientInformationFactory.jcell_instance value))

(define (InputAutomationClientInformationFactory.jinit_0 this)
  (void))
(define (InputAutomationClientInformationFactory.jnew_0)
  (define this (new InputAutomationClientInformationFactory% [jclass "InputAutomationClientInformationFactory"]))
  (InputAutomationClientInformationFactory.jinit_0 this)
  this)

(define (InputAutomationClientInformationFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (InputAutomationClientInformationFactory.jstatic_instance)))))



