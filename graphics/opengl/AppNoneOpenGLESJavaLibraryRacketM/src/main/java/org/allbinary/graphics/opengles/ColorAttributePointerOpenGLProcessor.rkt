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

(define ColorAttributePointerOpenGLProcessor%
  (class ObjectThreedOpenGLProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.ColorAttributePointerOpenGLProcessor")
    (define/override (jm_process_2 _gl _anyType)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (ColorAttributePointerOpenGLProcessor.jclassValue) ColorAttributePointerOpenGLProcessor%)
(JR.registerType "ColorAttributePointerOpenGLProcessor" ColorAttributePointerOpenGLProcessor%)

(define ColorAttributePointerOpenGLProcessor.jcell_instance 'jnone)
(define (ColorAttributePointerOpenGLProcessor.jstatic_instance)
  (when (eq? ColorAttributePointerOpenGLProcessor.jcell_instance 'jnone) (set! ColorAttributePointerOpenGLProcessor.jcell_instance (ColorAttributePointerOpenGLProcessor.jnew_0)))
  ColorAttributePointerOpenGLProcessor.jcell_instance)
(define (ColorAttributePointerOpenGLProcessor.jsetstatic_instance value) (set! ColorAttributePointerOpenGLProcessor.jcell_instance value))

(define (ColorAttributePointerOpenGLProcessor.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ColorAttributePointerOpenGLProcessor.jnew_0)
  (define this (new ColorAttributePointerOpenGLProcessor% [jclass "ColorAttributePointerOpenGLProcessor"]))
  (ColorAttributePointerOpenGLProcessor.jinit_0 this)
  this)

(define (ColorAttributePointerOpenGLProcessor.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ColorAttributePointerOpenGLProcessor.jstatic_instance)))))



