#lang racket/base
;; Generated Code Do Not Modify
;; package org.platform.opengl

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define OpenGLGLU%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.platform.opengl.OpenGLGLU")
    (define/public (jm_gluLookAt_10 _gl _eyeX _eyeY _eyeZ _centerX _centerY _centerZ _upX _upY _upZ)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_gluProject_12 _gl _objX _objY _objZ _model _modelOffset _project _projectOffset _view _viewOffset _win _winOffset)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_gluUnProject_12 _gl _winX _winY _winZ _model _modelOffset _project _projectOffset _view _viewOffset _obj _objOffset)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_glFrustumf_7 _gl _lt _rt _btm _top _zNear _zFar)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (OpenGLGLU.jclassValue) OpenGLGLU%)
(JR.registerType "OpenGLGLU" OpenGLGLU%)

(define OpenGLGLU.jcell_instance 'jnone)
(define (OpenGLGLU.jstatic_instance)
  (when (eq? OpenGLGLU.jcell_instance 'jnone) (set! OpenGLGLU.jcell_instance (OpenGLGLU.jnew_0)))
  OpenGLGLU.jcell_instance)
(define (OpenGLGLU.jsetstatic_instance value) (set! OpenGLGLU.jcell_instance value))

(define (OpenGLGLU.jinit_0 this)
  (void))
(define (OpenGLGLU.jnew_0)
  (define this (new OpenGLGLU% [jclass "OpenGLGLU"]))
  (OpenGLGLU.jinit_0 this)
  this)

(define (OpenGLGLU.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (OpenGLGLU.jstatic_instance)))))



