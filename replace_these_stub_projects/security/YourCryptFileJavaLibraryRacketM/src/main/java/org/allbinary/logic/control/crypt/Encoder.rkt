#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.logic.control.crypt

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define Encoder%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.control.crypt.Encoder")))
(define (Encoder.jclassValue) Encoder%)
(JR.registerType "Encoder" Encoder%)

(define (Encoder.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (Encoder.jnew_0)
  (define this (new Encoder% [jclass "Encoder"]))
  (Encoder.jinit_0 this)
  this)

(define (Encoder.jm_encode_1 _value)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))

(define (Encoder.jm_decode_1 _value)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))



