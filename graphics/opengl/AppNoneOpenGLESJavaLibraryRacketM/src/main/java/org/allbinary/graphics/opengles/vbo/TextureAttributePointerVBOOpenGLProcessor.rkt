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

(define TextureAttributePointerVBOOpenGLProcessor%
  (class ObjectThreedOpenGLProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.vbo.TextureAttributePointerVBOOpenGLProcessor")
    (define/override (jm_process_2 _gl _anyType)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (TextureAttributePointerVBOOpenGLProcessor.jclassValue) TextureAttributePointerVBOOpenGLProcessor%)
(JR.registerType "TextureAttributePointerVBOOpenGLProcessor" TextureAttributePointerVBOOpenGLProcessor%)

(define TextureAttributePointerVBOOpenGLProcessor.jcell_instance 'jnone)
(define (TextureAttributePointerVBOOpenGLProcessor.jstatic_instance)
  (when (eq? TextureAttributePointerVBOOpenGLProcessor.jcell_instance 'jnone) (set! TextureAttributePointerVBOOpenGLProcessor.jcell_instance (TextureAttributePointerVBOOpenGLProcessor.jnew_0)))
  TextureAttributePointerVBOOpenGLProcessor.jcell_instance)
(define (TextureAttributePointerVBOOpenGLProcessor.jsetstatic_instance value) (set! TextureAttributePointerVBOOpenGLProcessor.jcell_instance value))

(define (TextureAttributePointerVBOOpenGLProcessor.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (TextureAttributePointerVBOOpenGLProcessor.jnew_0)
  (define this (new TextureAttributePointerVBOOpenGLProcessor% [jclass "TextureAttributePointerVBOOpenGLProcessor"]))
  (TextureAttributePointerVBOOpenGLProcessor.jinit_0 this)
  this)

(define (TextureAttributePointerVBOOpenGLProcessor.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TextureAttributePointerVBOOpenGLProcessor.jstatic_instance)))))



