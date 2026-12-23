#lang racket/base
;; Generated Code Do Not Modify
;; package org.osgi.framework

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define BundleActivator%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.osgi.framework.BundleActivator")))
(define (BundleActivator.jclassValue) BundleActivator%)
(JR.registerType "BundleActivator" BundleActivator%)

(define (BundleActivator.jinit_0 this)
  (void))
(define (BundleActivator.jnew_0)
  (define this (new BundleActivator% [jclass "BundleActivator"]))
  (BundleActivator.jinit_0 this)
  this)



