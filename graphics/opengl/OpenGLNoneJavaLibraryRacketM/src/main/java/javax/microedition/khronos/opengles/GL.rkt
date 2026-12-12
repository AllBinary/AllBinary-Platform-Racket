#lang racket/base
;; Generated Code Do Not Modify
;; package javax.microedition.khronos.opengles

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GL%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "javax.microedition.khronos.opengles.GL")))
(define (GL.jclassValue) GL%)
(JR.registerType "GL" GL%)

(define (GL.jinit_0 this)
  (void))
(define (GL.jnew_0)
  (define this (new GL% [jclass "GL"]))
  (GL.jinit_0 this)
  this)



