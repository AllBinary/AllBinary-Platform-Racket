#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.image.opengles

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define OpenGLSurfaceChangedInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.image.opengles.OpenGLSurfaceChangedInterface")
    (define/public (jm_set_1 _gl)
      (raise (JR.newException "AbstractMethodError" "set")))))
(define (OpenGLSurfaceChangedInterface.jclassValue) OpenGLSurfaceChangedInterface%)
(JR.registerType "OpenGLSurfaceChangedInterface" OpenGLSurfaceChangedInterface%)

(define (OpenGLSurfaceChangedInterface.jinit_0 this)
  (void))
(define (OpenGLSurfaceChangedInterface.jnew_0)
  (define this (new OpenGLSurfaceChangedInterface% [jclass "OpenGLSurfaceChangedInterface"]))
  (OpenGLSurfaceChangedInterface.jinit_0 this)
  this)



