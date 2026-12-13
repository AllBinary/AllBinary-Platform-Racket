#lang racket/base
;; Generated Code Do Not Modify
;; package javax.microedition.khronos.opengles

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./GL.rkt")
(provide (all-defined-out))
(provide (all-from-out "./GL.rkt"))

(define GL10%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "javax.microedition.khronos.opengles.GL10")))
(define (GL10.jclassValue) GL10%)
(JR.registerType "GL10" GL10%)

(define (GL10.jinit_0 this)
  (void))
(define (GL10.jnew_0)
  (define this (new GL10% [jclass "GL10"]))
  (GL10.jinit_0 this)
  this)



