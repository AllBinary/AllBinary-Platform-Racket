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
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define OpenGLVersionValidator%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.OpenGLVersionValidator")
    (field [f_EGL_CONTEXT_CLIENT_VERSION_VALUE 0])
    (define/public (jm_isGL31OrHigher_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_isAvailable_1 _glVersionRequired)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_setShaderComposite_2 _shaderComposite _anyType)
    (let ()
      (let/ec jreturn (void))))))
(define (OpenGLVersionValidator.jclassValue) OpenGLVersionValidator%)
(JR.registerType "OpenGLVersionValidator" OpenGLVersionValidator%)

(define OpenGLVersionValidator.jcell_instance 'jnone)
(define (OpenGLVersionValidator.jstatic_instance)
  (when (eq? OpenGLVersionValidator.jcell_instance 'jnone) (set! OpenGLVersionValidator.jcell_instance (OpenGLVersionValidator.jnew_0)))
  OpenGLVersionValidator.jcell_instance)
(define (OpenGLVersionValidator.jsetstatic_instance value) (set! OpenGLVersionValidator.jcell_instance value))

(define (OpenGLVersionValidator.jinit_0 this)
    (set-field! f_EGL_CONTEXT_CLIENT_VERSION_VALUE this (JR.i32 (- 1)))
  (void))
(define (OpenGLVersionValidator.jnew_0)
  (define this (new OpenGLVersionValidator% [jclass "OpenGLVersionValidator"]))
  (OpenGLVersionValidator.jinit_0 this)
  this)

(define (OpenGLVersionValidator.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (OpenGLVersionValidator.jstatic_instance)))))



