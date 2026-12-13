#lang racket/base
;; Generated Code Do Not Modify
;; package javax.microedition.khronos.opengles

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./GL.rkt")
(provide (all-defined-out))
(provide (all-from-out "./GL.rkt"))

(define GL11Ext%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "javax.microedition.khronos.opengles.GL11Ext")))
(define (GL11Ext.jclassValue) GL11Ext%)
(JR.registerType "GL11Ext" GL11Ext%)

(define (GL11Ext.jinit_0 this)
  (void))
(define (GL11Ext.jnew_0)
  (define this (new GL11Ext% [jclass "GL11Ext"]))
  (GL11Ext.jinit_0 this)
  this)



