#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.device

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(lazy-require ["./OpenGLESNullGraphicsFactory.rkt" (OpenGLESNullGraphicsFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define OpenGLESGraphicsFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.device.OpenGLESGraphicsFactory")
    (define/public (jm_getOpenGLESGraphicsInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (OpenGLESNullGraphicsFactory.jm_getInstance_0)))))))
(define (OpenGLESGraphicsFactory.jclassValue) OpenGLESGraphicsFactory%)
(JR.registerType "OpenGLESGraphicsFactory" OpenGLESGraphicsFactory%)

(define (OpenGLESGraphicsFactory.jinit_0 this)
  (void))
(define (OpenGLESGraphicsFactory.jnew_0)
  (define this (new OpenGLESGraphicsFactory% [jclass "OpenGLESGraphicsFactory"]))
  (OpenGLESGraphicsFactory.jinit_0 this)
  this)



