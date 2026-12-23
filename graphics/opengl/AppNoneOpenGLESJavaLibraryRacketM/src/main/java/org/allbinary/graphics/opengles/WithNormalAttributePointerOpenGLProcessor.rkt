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

(define WithNormalAttributePointerOpenGLProcessor%
  (class ObjectThreedOpenGLProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.WithNormalAttributePointerOpenGLProcessor")
    (define/override (jm_process_2 _gl _aObject3d)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (WithNormalAttributePointerOpenGLProcessor.jclassValue) WithNormalAttributePointerOpenGLProcessor%)
(JR.registerType "WithNormalAttributePointerOpenGLProcessor" WithNormalAttributePointerOpenGLProcessor%)

(define WithNormalAttributePointerOpenGLProcessor.jcell_instance 'jnone)
(define (WithNormalAttributePointerOpenGLProcessor.jstatic_instance)
  (when (eq? WithNormalAttributePointerOpenGLProcessor.jcell_instance 'jnone) (set! WithNormalAttributePointerOpenGLProcessor.jcell_instance (WithNormalAttributePointerOpenGLProcessor.jnew_0)))
  WithNormalAttributePointerOpenGLProcessor.jcell_instance)
(define (WithNormalAttributePointerOpenGLProcessor.jsetstatic_instance value) (set! WithNormalAttributePointerOpenGLProcessor.jcell_instance value))

(define (WithNormalAttributePointerOpenGLProcessor.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (WithNormalAttributePointerOpenGLProcessor.jnew_0)
  (define this (new WithNormalAttributePointerOpenGLProcessor% [jclass "WithNormalAttributePointerOpenGLProcessor"]))
  (WithNormalAttributePointerOpenGLProcessor.jinit_0 this)
  this)

(define (WithNormalAttributePointerOpenGLProcessor.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (WithNormalAttributePointerOpenGLProcessor.jstatic_instance)))))



