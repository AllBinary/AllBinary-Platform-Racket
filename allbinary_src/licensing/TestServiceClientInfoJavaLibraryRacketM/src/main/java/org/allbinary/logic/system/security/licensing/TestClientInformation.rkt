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

(define TestClientInformation%
  (class AbeClientInformation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.security.licensing.TestClientInformation")))
(define (TestClientInformation.jclassValue) TestClientInformation%)
(JR.registerType "TestClientInformation" TestClientInformation%)

(JR.registerClass! TestClientInformation% AbeClientInformation% #f)

(define (TestClientInformation.jinit_0 this)
  (AbeClientInformation.jinit_4 this "Test App Name" "0.0.1" "Test App Name 0.0.1" "TA")
    (let ()
      (let/ec jreturn
        (void))))
(define (TestClientInformation.jnew_0)
  (JR.clinitChain AbeClientInformation%)
  (define this (new TestClientInformation% [jclass "TestClientInformation"]))
  (TestClientInformation.jinit_0 this)
  this)



