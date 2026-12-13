#lang racket/base
;; Generated Code Do Not Modify
;; package javax.microedition.khronos.opengles

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./GL10.rkt")
(provide (all-defined-out))
(provide (all-from-out "./GL10.rkt"))

(define GL11%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "javax.microedition.khronos.opengles.GL11")))
(define (GL11.jclassValue) GL11%)
(JR.registerType "GL11" GL11%)

(define (GL11.jinit_0 this)
  (void))
(define (GL11.jnew_0)
  (define this (new GL11% [jclass "GL11"]))
  (GL11.jinit_0 this)
  this)



