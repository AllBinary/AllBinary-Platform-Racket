#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.graphics.opengles

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define OpenGLThreadUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.OpenGLThreadUtil")
    (define/public (jm_set_1 _glSurfaceView)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_onPause_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_onResume_0)
    (let ()
      (let/ec jreturn (void))))))
(define (OpenGLThreadUtil.jclassValue) OpenGLThreadUtil%)
(JR.registerType "OpenGLThreadUtil" OpenGLThreadUtil%)

(define OpenGLThreadUtil.jcell_instance 'jnone)
(define (OpenGLThreadUtil.jstatic_instance)
  (when (eq? OpenGLThreadUtil.jcell_instance 'jnone) (set! OpenGLThreadUtil.jcell_instance (OpenGLThreadUtil.jnew_0)))
  OpenGLThreadUtil.jcell_instance)
(define (OpenGLThreadUtil.jsetstatic_instance value) (set! OpenGLThreadUtil.jcell_instance value))

(define (OpenGLThreadUtil.jinit_0 this)
  (void))
(define (OpenGLThreadUtil.jnew_0)
  (define this (new OpenGLThreadUtil% [jclass "OpenGLThreadUtil"]))
  (OpenGLThreadUtil.jinit_0 this)
  this)

(define (OpenGLThreadUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (OpenGLThreadUtil.jstatic_instance)))))



