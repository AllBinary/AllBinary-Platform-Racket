#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.graphics.form.item

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ABCustomItemCommandListener%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.form.item.ABCustomItemCommandListener")))
(define (ABCustomItemCommandListener.jclassValue) ABCustomItemCommandListener%)
(JR.registerType "ABCustomItemCommandListener" ABCustomItemCommandListener%)

(define (ABCustomItemCommandListener.jinit_0 this)
  (void))
(define (ABCustomItemCommandListener.jnew_0)
  (define this (new ABCustomItemCommandListener% [jclass "ABCustomItemCommandListener"]))
  (ABCustomItemCommandListener.jinit_0 this)
  this)



