#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.logic.control.crypt

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define SuperCrypt%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.control.crypt.SuperCrypt")
    (define/public (jm_encrypt_1 _value)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_decrypt_1 _value)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))))
(define (SuperCrypt.jclassValue) SuperCrypt%)
(JR.registerType "SuperCrypt" SuperCrypt%)

(define SuperCrypt.jcell_KEYMAX 'jnone)
(define (SuperCrypt.jstatic_KEYMAX)
  (when (eq? SuperCrypt.jcell_KEYMAX 'jnone) (set! SuperCrypt.jcell_KEYMAX 0))
  SuperCrypt.jcell_KEYMAX)
(define (SuperCrypt.jsetstatic_KEYMAX value) (set! SuperCrypt.jcell_KEYMAX value))

(define (SuperCrypt.jinit_1 this _key)
    (let ()
      (let/ec jreturn (void))))
(define (SuperCrypt.jnew_1 _key)
  (define this (new SuperCrypt% [jclass "SuperCrypt"]))
  (SuperCrypt.jinit_1 this _key)
  this)



