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
    (define/public (jm_makeByteBuffer_2 _bmp _flip)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_texImage2D_8 jp1 jp2 jp3 jp4 jp5 jp6 jp7 jp8)
      (cond))))
(define (OpenGLGLUUtils.jclassValue) OpenGLGLUUtils%)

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



