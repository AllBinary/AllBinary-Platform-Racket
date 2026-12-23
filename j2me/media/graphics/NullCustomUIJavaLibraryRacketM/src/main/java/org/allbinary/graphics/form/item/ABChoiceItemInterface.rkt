#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.graphics.form.item

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ABChoiceItemInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.form.item.ABChoiceItemInterface")))
(define (ABChoiceItemInterface.jclassValue) ABChoiceItemInterface%)
(JR.registerType "ABChoiceItemInterface" ABChoiceItemInterface%)

(define (ABChoiceItemInterface.jinit_0 this)
  (void))
(define (ABChoiceItemInterface.jnew_0)
  (define this (new ABChoiceItemInterface% [jclass "ABChoiceItemInterface"]))
  (ABChoiceItemInterface.jinit_0 this)
  this)



