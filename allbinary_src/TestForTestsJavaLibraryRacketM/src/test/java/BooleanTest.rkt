#lang racket/base
;; Generated Code Do Not Modify

(require racket/class racket/lazy-require
  "./allbinary_java.rkt")
(provide (all-defined-out))

(define BooleanTest%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "BooleanTest")))
(define (BooleanTest.jclassValue) BooleanTest%)
(JR.registerType "BooleanTest" BooleanTest%)

(define (BooleanTest.jinit_0 this)
  (void))
(define (BooleanTest.jnew_0)
  (define this (new BooleanTest% [jclass "BooleanTest"]))
  (BooleanTest.jinit_0 this)
  this)



