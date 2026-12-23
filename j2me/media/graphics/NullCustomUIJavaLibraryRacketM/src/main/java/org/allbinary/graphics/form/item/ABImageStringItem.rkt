#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.graphics.form.item

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ABImageStringItem%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.form.item.ABImageStringItem")))
(define (ABImageStringItem.jclassValue) ABImageStringItem%)
(JR.registerType "ABImageStringItem" ABImageStringItem%)

(define (ABImageStringItem.jinit_0 this)
  (void))
(define (ABImageStringItem.jnew_0)
  (define this (new ABImageStringItem% [jclass "ABImageStringItem"]))
  (ABImageStringItem.jinit_0 this)
  this)



