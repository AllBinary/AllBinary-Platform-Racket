#lang racket/base
;; Generated Code Do Not Modify
;; package org.osgi.framework

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define Bundle%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.osgi.framework.Bundle")
    (define/public (jm_getSymbolicName_0)
      (raise (JR.newException "AbstractMethodError" "getSymbolicName")))
    (define/public (jm_start_0)
      (raise (JR.newException "AbstractMethodError" "start")))
    (define/public (jm_start_1 _options)
      (raise (JR.newException "AbstractMethodError" "start")))))
(define (Bundle.jclassValue) Bundle%)
(JR.registerType "Bundle" Bundle%)

(define (Bundle.jinit_0 this)
  (void))
(define (Bundle.jnew_0)
  (define this (new Bundle% [jclass "Bundle"]))
  (Bundle.jinit_0 this)
  this)



