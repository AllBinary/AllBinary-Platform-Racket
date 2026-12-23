#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
;;  
;; By agreeing to this license you and any business entity you represent are 
;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;  
;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;  
;; Created By: Travis Berthelot 
;;   
;; Generated Code Do Not Modify
;; package org.allbinary.graphics.opengles.vbo

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/graphics/threed/min3d/renderer/processor/ObjectThreedOpenGLProcessor.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/graphics/threed/min3d/renderer/processor/ObjectThreedOpenGLProcessor.rkt"))

(define ColorAttributePointerVBOOpenGLProcessor%
  (class ObjectThreedOpenGLProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.vbo.ColorAttributePointerVBOOpenGLProcessor")
    (define/override (jm_process_2 _gl _anyType)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (ColorAttributePointerVBOOpenGLProcessor.jclassValue) ColorAttributePointerVBOOpenGLProcessor%)
(JR.registerType "ColorAttributePointerVBOOpenGLProcessor" ColorAttributePointerVBOOpenGLProcessor%)

(define ColorAttributePointerVBOOpenGLProcessor.jcell_instance 'jnone)
(define (ColorAttributePointerVBOOpenGLProcessor.jstatic_instance)
  (when (eq? ColorAttributePointerVBOOpenGLProcessor.jcell_instance 'jnone) (set! ColorAttributePointerVBOOpenGLProcessor.jcell_instance (ColorAttributePointerVBOOpenGLProcessor.jnew_0)))
  ColorAttributePointerVBOOpenGLProcessor.jcell_instance)
(define (ColorAttributePointerVBOOpenGLProcessor.jsetstatic_instance value) (set! ColorAttributePointerVBOOpenGLProcessor.jcell_instance value))

(define (ColorAttributePointerVBOOpenGLProcessor.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ColorAttributePointerVBOOpenGLProcessor.jnew_0)
  (define this (new ColorAttributePointerVBOOpenGLProcessor% [jclass "ColorAttributePointerVBOOpenGLProcessor"]))
  (ColorAttributePointerVBOOpenGLProcessor.jinit_0 this)
  this)

(define (ColorAttributePointerVBOOpenGLProcessor.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ColorAttributePointerVBOOpenGLProcessor.jstatic_instance)))))



