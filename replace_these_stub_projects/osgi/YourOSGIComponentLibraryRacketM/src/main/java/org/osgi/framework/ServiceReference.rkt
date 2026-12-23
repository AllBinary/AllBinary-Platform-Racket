#lang racket/base
;; Generated Code Do Not Modify
;; package org.osgi.framework

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/lang/Comparable.rkt")
(provide (all-defined-out))

(define ServiceReference%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.osgi.framework.ServiceReference")
    (define/public (jm_getProperty_1 _key)
      (raise (JR.newException "AbstractMethodError" "getProperty")))
    (define/public (jm_getPropertyKeys_0)
      (raise (JR.newException "AbstractMethodError" "getPropertyKeys")))))
(define (ServiceReference.jclassValue) ServiceReference%)
(JR.registerType "ServiceReference" ServiceReference%)

(define (ServiceReference.jinit_0 this)
  (void))
(define (ServiceReference.jnew_0)
  (define this (new ServiceReference% [jclass "ServiceReference"]))
  (ServiceReference.jinit_0 this)
  this)



