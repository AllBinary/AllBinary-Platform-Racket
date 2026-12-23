#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.graphics.form.item

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ImageItem%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.form.item.ImageItem")))
(define (ImageItem.jclassValue) ImageItem%)
(JR.registerType "ImageItem" ImageItem%)

(define (ImageItem.jinit_0 this)
  (void))
(define (ImageItem.jnew_0)
  (define this (new ImageItem% [jclass "ImageItem"]))
  (ImageItem.jinit_0 this)
  this)



