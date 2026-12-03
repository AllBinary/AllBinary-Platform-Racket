#lang racket/base
;; Generated Code Do Not Modify
;; package javax.microedition.khronos.opengles

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GL%
  (class JObject%
    (super-new)))
(define (GL.jclassValue) GL%)

(define (GL.jinit_0 this)
  (void))
(define (GL.jnew_0)
  (define this (new GL% [jclass "GL"]))
  (GL.jinit_0 this)
  this)



