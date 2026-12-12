#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.graphics.opengles.shader

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/graphics/opengles/OpenGLProcessor.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/graphics/opengles/OpenGLProcessor.rkt"))

(define ShaderOpenGLProcessor%
  (class OpenGLProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.shader.ShaderOpenGLProcessor")
    (define/public (jm_process0_1 _gl)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_process1_1 _gl)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_process_1 _gl)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_process2_1 _gl)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_process3_1 _gl)
    (let ()
      (let/ec jreturn (void))))))
(define (ShaderOpenGLProcessor.jclassValue) ShaderOpenGLProcessor%)
(JR.registerType "ShaderOpenGLProcessor" ShaderOpenGLProcessor%)

(JR.registerClass! ShaderOpenGLProcessor% OpenGLProcessor% #f)

(define (ShaderOpenGLProcessor.jinit_0 this)
  (OpenGLProcessor.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ShaderOpenGLProcessor.jnew_0)
  (JR.clinitChain OpenGLProcessor%)
  (define this (new ShaderOpenGLProcessor% [jclass "ShaderOpenGLProcessor"]))
  (ShaderOpenGLProcessor.jinit_0 this)
  this)



