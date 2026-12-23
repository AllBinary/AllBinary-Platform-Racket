#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt")
(lazy-require ["./R_drawable.rkt" (R_drawable.jnew_0)])
(lazy-require ["./R_id.rkt" (R_id.jnew_0)])
(lazy-require ["./R_layout.rkt" (R_layout.jnew_0)])
(lazy-require ["./R_raw.rkt" (R_raw.jnew_0)])
(lazy-require ["./R_string.rkt" (R_string.jnew_0)])
(provide (all-defined-out))

(define AndroidResources%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.AndroidResources")
    (field [f_drawable JR.null])
    (field [f_id JR.null])
    (field [f_layout JR.null])
    (field [f_raw JR.null])
    (field [f_string JR.null])))
(define (AndroidResources.jclassValue) AndroidResources%)
(JR.registerType "AndroidResources" AndroidResources%)

(define AndroidResources.jcell_instance 'jnone)
(define (AndroidResources.jstatic_instance)
  (when (eq? AndroidResources.jcell_instance 'jnone) (set! AndroidResources.jcell_instance (AndroidResources.jnew_0)))
  AndroidResources.jcell_instance)
(define (AndroidResources.jsetstatic_instance value) (set! AndroidResources.jcell_instance value))

(define (AndroidResources.jinit_0 this)
    (set-field! f_drawable this (R_drawable.jnew_0))
    (set-field! f_id this (R_id.jnew_0))
    (set-field! f_layout this (R_layout.jnew_0))
    (set-field! f_raw this (R_raw.jnew_0))
    (set-field! f_string this (R_string.jnew_0))
  (void))
(define (AndroidResources.jnew_0)
  (define this (new AndroidResources% [jclass "AndroidResources"]))
  (AndroidResources.jinit_0 this)
  this)

(define (AndroidResources.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AndroidResources.jstatic_instance)))))



