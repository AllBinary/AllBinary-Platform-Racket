#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.graphics.opengles

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/graphics/threed/min3d/renderer/processor/ObjectThreedOpenGLProcessor.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/graphics/threed/min3d/renderer/processor/ObjectThreedOpenGLProcessor.rkt"))

(define EnableFacesShaderOpenGLProcessor%
  (class ObjectThreedOpenGLProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.EnableFacesShaderOpenGLProcessor")
    (define/override (jm_process_2 _gl _anyType)
    (let ()
      (let/ec jreturn (void))))))
(define (EnableFacesShaderOpenGLProcessor.jclassValue) EnableFacesShaderOpenGLProcessor%)
(JR.registerType "EnableFacesShaderOpenGLProcessor" EnableFacesShaderOpenGLProcessor%)

(define EnableFacesShaderOpenGLProcessor.jcell_instance 'jnone)
(define (EnableFacesShaderOpenGLProcessor.jstatic_instance)
  (when (eq? EnableFacesShaderOpenGLProcessor.jcell_instance 'jnone) (set! EnableFacesShaderOpenGLProcessor.jcell_instance (EnableFacesShaderOpenGLProcessor.jnew_0)))
  EnableFacesShaderOpenGLProcessor.jcell_instance)
(define (EnableFacesShaderOpenGLProcessor.jsetstatic_instance value) (set! EnableFacesShaderOpenGLProcessor.jcell_instance value))

(define (EnableFacesShaderOpenGLProcessor.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (EnableFacesShaderOpenGLProcessor.jnew_0)
  (define this (new EnableFacesShaderOpenGLProcessor% [jclass "EnableFacesShaderOpenGLProcessor"]))
  (EnableFacesShaderOpenGLProcessor.jinit_0 this)
  this)

(define (EnableFacesShaderOpenGLProcessor.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (EnableFacesShaderOpenGLProcessor.jstatic_instance)))))



