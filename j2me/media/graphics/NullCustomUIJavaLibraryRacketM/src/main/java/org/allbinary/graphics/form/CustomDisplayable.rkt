#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.graphics.form

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define CustomDisplayable%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.form.CustomDisplayable")
    (define/public (jm_setTitle_1 _title)
    (let ()
      (let/ec jreturn (void))))))
(define (CustomDisplayable.jclassValue) CustomDisplayable%)
(JR.registerType "CustomDisplayable" CustomDisplayable%)

(define (CustomDisplayable.jinit_0 this)
  (void))
(define (CustomDisplayable.jnew_0)
  (define this (new CustomDisplayable% [jclass "CustomDisplayable"]))
  (CustomDisplayable.jinit_0 this)
  this)



