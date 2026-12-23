#lang racket/base
;; Generated Code Do Not Modify
;; package org.osgi.framework

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define BundleException%
  (class Exception%
    (super-new)
    (define/override (jm_getClass_0) "org.osgi.framework.BundleException")))
(define (BundleException.jclassValue) BundleException%)
(JR.registerType "BundleException" BundleException%)

(define (BundleException.jinit_0 this)
  (void))
(define (BundleException.jnew_0)
  (define this (new BundleException% [jclass "BundleException"]))
  (BundleException.jinit_0 this)
  this)



