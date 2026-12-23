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
;; package org.allbinary.logic.system.security.licensing

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "./AbeClientInformation.rkt")
(provide (all-defined-out))
(provide (all-from-out "./AbeClientInformation.rkt"))

(define InputAutomationClientInformation%
  (class AbeClientInformation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.security.licensing.InputAutomationClientInformation")))
(define (InputAutomationClientInformation.jclassValue) InputAutomationClientInformation%)
(JR.registerType "InputAutomationClientInformation" InputAutomationClientInformation%)

(JR.registerClass! InputAutomationClientInformation% AbeClientInformation% #f)

(define (InputAutomationClientInformation.jinit_0 this)
  (AbeClientInformation.jinit_4 this "InputAutomationTool" "0.0.1" "InputAutomationTool 0.0.1" "IA")
    (let ()
      (let/ec jreturn
        (void))))
(define (InputAutomationClientInformation.jnew_0)
  (JR.clinitChain AbeClientInformation%)
  (define this (new InputAutomationClientInformation% [jclass "InputAutomationClientInformation"]))
  (InputAutomationClientInformation.jinit_0 this)
  this)



