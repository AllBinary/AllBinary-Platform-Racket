#lang racket/base
;; Generated Code Do Not Modify
;; package org.osgi.framework

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ServiceFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.osgi.framework.ServiceFactory")))
(define (ServiceFactory.jclassValue) ServiceFactory%)
(JR.registerType "ServiceFactory" ServiceFactory%)

(define (ServiceFactory.jinit_0 this)
  (void))
(define (ServiceFactory.jnew_0)
  (define this (new ServiceFactory% [jclass "ServiceFactory"]))
  (ServiceFactory.jinit_0 this)
  this)



