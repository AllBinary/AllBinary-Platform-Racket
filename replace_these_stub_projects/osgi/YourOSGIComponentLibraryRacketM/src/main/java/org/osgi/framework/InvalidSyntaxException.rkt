#lang racket/base
;; Generated Code Do Not Modify
;; package org.osgi.framework

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define InvalidSyntaxException%
  (class Exception%
    (super-new)
    (define/override (jm_getClass_0) "org.osgi.framework.InvalidSyntaxException")))
(define (InvalidSyntaxException.jclassValue) InvalidSyntaxException%)
(JR.registerType "InvalidSyntaxException" InvalidSyntaxException%)

(define (InvalidSyntaxException.jinit_0 this)
  (void))
(define (InvalidSyntaxException.jnew_0)
  (define this (new InvalidSyntaxException% [jclass "InvalidSyntaxException"]))
  (InvalidSyntaxException.jinit_0 this)
  this)



