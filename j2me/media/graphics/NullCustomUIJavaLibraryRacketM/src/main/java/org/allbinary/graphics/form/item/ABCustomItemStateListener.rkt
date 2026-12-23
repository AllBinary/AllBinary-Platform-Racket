#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.graphics.form.item

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ABCustomItemStateListener%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.form.item.ABCustomItemStateListener")))
(define (ABCustomItemStateListener.jclassValue) ABCustomItemStateListener%)
(JR.registerType "ABCustomItemStateListener" ABCustomItemStateListener%)

(define (ABCustomItemStateListener.jinit_0 this)
  (void))
(define (ABCustomItemStateListener.jnew_0)
  (define this (new ABCustomItemStateListener% [jclass "ABCustomItemStateListener"]))
  (ABCustomItemStateListener.jinit_0 this)
  this)



