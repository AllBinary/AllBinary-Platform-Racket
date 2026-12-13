#lang racket/base
;; Generated Code Do Not Modify
;; package org.platform.opengl

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../org/allbinary/platform/opengles/PlatformTextureBaseFactory.rkt")
(lazy-require ["./OpenGLGLUUtils.rkt" (OpenGLGLUUtils.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../org/allbinary/platform/opengles/PlatformTextureBaseFactory.rkt"))

(define OpenGLTextureFactory%
  (class PlatformTextureBaseFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.platform.opengl.OpenGLTextureFactory")
    (field [f_gluUtils JR.null])
    (define/override (jm_load_6 _gl _target _level _image _border _flip)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (OpenGLTextureFactory.jclassValue) OpenGLTextureFactory%)
(JR.registerType "OpenGLTextureFactory" OpenGLTextureFactory%)

(JR.registerClass! OpenGLTextureFactory% PlatformTextureBaseFactory% #f)

(define OpenGLTextureFactory.jcell_instance 'jnone)
(define (OpenGLTextureFactory.jstatic_instance)
  (JR.clinitChain PlatformTextureBaseFactory%)
  (when (eq? OpenGLTextureFactory.jcell_instance 'jnone) (set! OpenGLTextureFactory.jcell_instance (OpenGLTextureFactory.jnew_0)))
  OpenGLTextureFactory.jcell_instance)
(define (OpenGLTextureFactory.jsetstatic_instance value)
  (JR.clinitChain PlatformTextureBaseFactory%) (set! OpenGLTextureFactory.jcell_instance value))

(define (OpenGLTextureFactory.jinit_0 this)
  (PlatformTextureBaseFactory.jinit_0 this)
    (set-field! f_gluUtils this (OpenGLGLUUtils.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (OpenGLTextureFactory.jnew_0)
  (JR.clinitChain PlatformTextureBaseFactory%)
  (define this (new OpenGLTextureFactory% [jclass "OpenGLTextureFactory"]))
  (OpenGLTextureFactory.jinit_0 this)
  this)

(define (OpenGLTextureFactory.jm_getInstance_0)
  (JR.clinitChain PlatformTextureBaseFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (OpenGLTextureFactory.jstatic_instance)))))



