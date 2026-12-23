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

(define TextureAttributePointerOpenGLProcessor%
  (class ObjectThreedOpenGLProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.TextureAttributePointerOpenGLProcessor")
    (define/override (jm_process_2 _gl _anyType)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (TextureAttributePointerOpenGLProcessor.jclassValue) TextureAttributePointerOpenGLProcessor%)
(JR.registerType "TextureAttributePointerOpenGLProcessor" TextureAttributePointerOpenGLProcessor%)

(define TextureAttributePointerOpenGLProcessor.jcell_instance 'jnone)
(define (TextureAttributePointerOpenGLProcessor.jstatic_instance)
  (when (eq? TextureAttributePointerOpenGLProcessor.jcell_instance 'jnone) (set! TextureAttributePointerOpenGLProcessor.jcell_instance (TextureAttributePointerOpenGLProcessor.jnew_0)))
  TextureAttributePointerOpenGLProcessor.jcell_instance)
(define (TextureAttributePointerOpenGLProcessor.jsetstatic_instance value) (set! TextureAttributePointerOpenGLProcessor.jcell_instance value))

(define (TextureAttributePointerOpenGLProcessor.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (TextureAttributePointerOpenGLProcessor.jnew_0)
  (define this (new TextureAttributePointerOpenGLProcessor% [jclass "TextureAttributePointerOpenGLProcessor"]))
  (TextureAttributePointerOpenGLProcessor.jinit_0 this)
  this)

(define (TextureAttributePointerOpenGLProcessor.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TextureAttributePointerOpenGLProcessor.jstatic_instance)))))



