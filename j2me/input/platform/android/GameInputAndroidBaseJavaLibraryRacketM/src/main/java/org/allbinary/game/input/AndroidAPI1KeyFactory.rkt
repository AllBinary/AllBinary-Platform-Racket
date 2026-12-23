#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./AndroidKeyFactory.rkt")
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./AndroidKeyFactory.rkt"))

(define AndroidAPI1KeyFactory%
  (class AndroidKeyFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.AndroidAPI1KeyFactory")))
(define (AndroidAPI1KeyFactory.jclassValue) AndroidAPI1KeyFactory%)
(JR.registerType "AndroidAPI1KeyFactory" AndroidAPI1KeyFactory%)

(JR.registerClass! AndroidAPI1KeyFactory% AndroidKeyFactory% #f)

(define AndroidAPI1KeyFactory.jcell_instance 'jnone)
(define (AndroidAPI1KeyFactory.jstatic_instance)
  (JR.clinitChain AndroidKeyFactory%)
  (when (eq? AndroidAPI1KeyFactory.jcell_instance 'jnone) (set! AndroidAPI1KeyFactory.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  AndroidAPI1KeyFactory.jcell_instance)
(define (AndroidAPI1KeyFactory.jsetstatic_instance value)
  (JR.clinitChain AndroidKeyFactory%) (set! AndroidAPI1KeyFactory.jcell_instance value))

(define (AndroidAPI1KeyFactory.jinit_0 this)
  (AndroidKeyFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (AndroidAPI1KeyFactory.jnew_0)
  (JR.clinitChain AndroidKeyFactory%)
  (define this (new AndroidAPI1KeyFactory% [jclass "AndroidAPI1KeyFactory"]))
  (AndroidAPI1KeyFactory.jinit_0 this)
  this)

(define (AndroidAPI1KeyFactory.jm_getInstance_0)
  (JR.clinitChain AndroidKeyFactory%)
    (let ()
      (let/ec jreturn
        (when (eq? (AndroidAPI1KeyFactory.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! AndroidAPI1KeyFactory.jcell_instance (AndroidAPI1KeyFactory.jnew_0))))
        (jreturn (AndroidAPI1KeyFactory.jstatic_instance)))))



