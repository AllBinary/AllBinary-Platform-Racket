#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.graphics.form.item

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ChoiceGroupItem%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.form.item.ChoiceGroupItem")))
(define (ChoiceGroupItem.jclassValue) ChoiceGroupItem%)
(JR.registerType "ChoiceGroupItem" ChoiceGroupItem%)

(define (ChoiceGroupItem.jinit_0 this)
  (void))
(define (ChoiceGroupItem.jnew_0)
  (define this (new ChoiceGroupItem% [jclass "ChoiceGroupItem"]))
  (ChoiceGroupItem.jinit_0 this)
  this)



