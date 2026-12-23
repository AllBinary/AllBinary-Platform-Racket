#lang racket/base
;; Generated Code Do Not Modify
;; package java.lang

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt")
(provide (all-defined-out))

;J2SE to J2ME compatibility
(define Deprecated%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "java.lang.Deprecated")))
(define (Deprecated.jclassValue) Deprecated%)
(JR.registerType "Deprecated" Deprecated%)

(define (Deprecated.jinit_0 this)
  (void))
(define (Deprecated.jnew_0)
  (define this (new Deprecated% [jclass "Deprecated"]))
  (Deprecated.jinit_0 this)
  this)



