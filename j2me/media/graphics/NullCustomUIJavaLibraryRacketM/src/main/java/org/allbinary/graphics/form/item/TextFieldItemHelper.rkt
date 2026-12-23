#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.graphics.form.item

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define TextFieldItemHelper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.form.item.TextFieldItemHelper")))
(define (TextFieldItemHelper.jclassValue) TextFieldItemHelper%)
(JR.registerType "TextFieldItemHelper" TextFieldItemHelper%)

(define (TextFieldItemHelper.jinit_0 this)
  (void))
(define (TextFieldItemHelper.jnew_0)
  (define this (new TextFieldItemHelper% [jclass "TextFieldItemHelper"]))
  (TextFieldItemHelper.jinit_0 this)
  this)



