#lang racket/base
;; Generated Code Do Not Modify
;; package org.platform.opengl

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/nio/ByteBuffer.rkt")
(provide (all-defined-out))

(define OpenGLGLUUtils%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.platform.opengl.OpenGLGLUUtils")
    (define/public (jm_makeByteBuffer_2 _bmp _flip)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_texImage2D_8 jp1 jp2 jp3 jp4 jp5 jp6 jp7 jp8)
      (cond
        [(and (JR.namedInstance? jp1 "GL10") (or (JR.null? jp2) (string? jp2)) (exact-integer? jp3) (exact-integer? jp4) (boolean? jp5) (JR.namedInstance? jp6 "OpenGLESImage") (exact-integer? jp7) (boolean? jp8))
         ((lambda (_gl _glVersion _target _level _generateMipMap _openGLESImage _border _flip)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException"))))) jp1 jp2 jp3 jp4 jp5 jp6 jp7 jp8)]
        [else
         ((lambda (_gl _glVersion _target _level _generateMipMap _bitmap _border _flip)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException"))))) jp1 jp2 jp3 jp4 jp5 jp6 jp7 jp8)]))))
(define (OpenGLGLUUtils.jclassValue) OpenGLGLUUtils%)
(JR.registerType "OpenGLGLUUtils" OpenGLGLUUtils%)

(define OpenGLGLUUtils.jcell_instance 'jnone)
(define (OpenGLGLUUtils.jstatic_instance)
  (when (eq? OpenGLGLUUtils.jcell_instance 'jnone) (set! OpenGLGLUUtils.jcell_instance (OpenGLGLUUtils.jnew_0)))
  OpenGLGLUUtils.jcell_instance)
(define (OpenGLGLUUtils.jsetstatic_instance value) (set! OpenGLGLUUtils.jcell_instance value))

(define (OpenGLGLUUtils.jinit_0 this)
  (void))
(define (OpenGLGLUUtils.jnew_0)
  (define this (new OpenGLGLUUtils% [jclass "OpenGLGLUUtils"]))
  (OpenGLGLUUtils.jinit_0 this)
  this)

(define (OpenGLGLUUtils.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (OpenGLGLUUtils.jstatic_instance)))))



