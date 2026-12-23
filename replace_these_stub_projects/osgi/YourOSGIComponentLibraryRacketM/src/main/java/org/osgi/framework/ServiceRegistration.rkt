#lang racket/base
;; Generated Code Do Not Modify
;; package org.osgi.framework

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ServiceRegistration%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.osgi.framework.ServiceRegistration")
    (define/public (jm_getReference_0)
      (raise (JR.newException "AbstractMethodError" "getReference")))))
(define (ServiceRegistration.jclassValue) ServiceRegistration%)
(JR.registerType "ServiceRegistration" ServiceRegistration%)

(define (ServiceRegistration.jinit_0 this)
  (void))
(define (ServiceRegistration.jnew_0)
  (define this (new ServiceRegistration% [jclass "ServiceRegistration"]))
  (ServiceRegistration.jinit_0 this)
  this)



