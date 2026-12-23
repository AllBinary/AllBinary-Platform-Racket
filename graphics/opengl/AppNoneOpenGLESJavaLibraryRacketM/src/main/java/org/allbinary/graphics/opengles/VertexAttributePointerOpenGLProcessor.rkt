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
;; package org.allbinary.graphics.opengles

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/graphics/threed/min3d/renderer/processor/ObjectThreedOpenGLProcessor.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/graphics/threed/min3d/renderer/processor/ObjectThreedOpenGLProcessor.rkt"))

(define VertexAttributePointerOpenGLProcessor%
  (class ObjectThreedOpenGLProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.VertexAttributePointerOpenGLProcessor")
    (define/override (jm_process_2 _gl _anyType)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (VertexAttributePointerOpenGLProcessor.jclassValue) VertexAttributePointerOpenGLProcessor%)
(JR.registerType "VertexAttributePointerOpenGLProcessor" VertexAttributePointerOpenGLProcessor%)

(define VertexAttributePointerOpenGLProcessor.jcell_instance 'jnone)
(define (VertexAttributePointerOpenGLProcessor.jstatic_instance)
  (when (eq? VertexAttributePointerOpenGLProcessor.jcell_instance 'jnone) (set! VertexAttributePointerOpenGLProcessor.jcell_instance (VertexAttributePointerOpenGLProcessor.jnew_0)))
  VertexAttributePointerOpenGLProcessor.jcell_instance)
(define (VertexAttributePointerOpenGLProcessor.jsetstatic_instance value) (set! VertexAttributePointerOpenGLProcessor.jcell_instance value))

(define (VertexAttributePointerOpenGLProcessor.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (VertexAttributePointerOpenGLProcessor.jnew_0)
  (define this (new VertexAttributePointerOpenGLProcessor% [jclass "VertexAttributePointerOpenGLProcessor"]))
  (VertexAttributePointerOpenGLProcessor.jinit_0 this)
  this)

(define (VertexAttributePointerOpenGLProcessor.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (VertexAttributePointerOpenGLProcessor.jstatic_instance)))))



