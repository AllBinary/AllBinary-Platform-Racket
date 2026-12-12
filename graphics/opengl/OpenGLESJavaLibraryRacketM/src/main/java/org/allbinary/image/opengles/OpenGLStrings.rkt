#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.image.opengles

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define OpenGLStrings%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.image.opengles.OpenGLStrings")
    (field [f_GL_ERROR_LABEL JR.null])
    (field [f_SET JR.null])))
(define (OpenGLStrings.jclassValue) OpenGLStrings%)
(JR.registerType "OpenGLStrings" OpenGLStrings%)

(define OpenGLStrings.jcell_instance 'jnone)
(define (OpenGLStrings.jstatic_instance)
  (when (eq? OpenGLStrings.jcell_instance 'jnone) (set! OpenGLStrings.jcell_instance (OpenGLStrings.jnew_0)))
  OpenGLStrings.jcell_instance)
(define (OpenGLStrings.jsetstatic_instance value) (set! OpenGLStrings.jcell_instance value))

(define (OpenGLStrings.jinit_0 this)
    (set-field! f_GL_ERROR_LABEL this "GLError: ")
    (set-field! f_SET this "set(GL10)")
  (void))
(define (OpenGLStrings.jnew_0)
  (define this (new OpenGLStrings% [jclass "OpenGLStrings"]))
  (OpenGLStrings.jinit_0 this)
  this)

(define (OpenGLStrings.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (OpenGLStrings.jstatic_instance)))))



