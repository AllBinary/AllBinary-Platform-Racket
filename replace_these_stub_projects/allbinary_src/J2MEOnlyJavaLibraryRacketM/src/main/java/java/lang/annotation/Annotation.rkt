#lang racket/base
;; Generated Code Do Not Modify
;; package java.lang.annotation

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define Annotation%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "java.lang.annotation.Annotation")
    (define/public (jm_annotationType_0)
      (raise (JR.newException "AbstractMethodError" "annotationType")))))
(define (Annotation.jclassValue) Annotation%)
(JR.registerType "Annotation" Annotation%)

(define (Annotation.jinit_0 this)
  (void))
(define (Annotation.jnew_0)
  (define this (new Annotation% [jclass "Annotation"]))
  (Annotation.jinit_0 this)
  this)



