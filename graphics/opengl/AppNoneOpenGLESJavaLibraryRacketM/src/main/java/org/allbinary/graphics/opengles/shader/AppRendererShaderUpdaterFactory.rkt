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
;; package org.allbinary.graphics.opengles.shader

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./ShaderUpdater.rkt")
(provide (all-defined-out))
(provide (all-from-out "./ShaderUpdater.rkt"))

(define AppRendererShaderUpdaterFactory%
  (class ShaderUpdater%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.shader.AppRendererShaderUpdaterFactory")
    (field [f_NULL_SHADER_COMPOSITE_ARRAY JR.null])
    (field [f_shaderCompositeArray JR.null])
    (field [f_shaderOpenGLProcessorArray JR.null])
    (define/public (jm_getTestShaders_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_shaderOpenGLProcessorArray this)))))
    (define/public (jm_setShaderComposite_1 _object3d)
    (let ()
      (let/ec jreturn (void))))))
(define (AppRendererShaderUpdaterFactory.jclassValue) AppRendererShaderUpdaterFactory%)
(JR.registerType "AppRendererShaderUpdaterFactory" AppRendererShaderUpdaterFactory%)

(JR.registerClass! AppRendererShaderUpdaterFactory% ShaderUpdater% #f)

(define AppRendererShaderUpdaterFactory.jcell_instanceC 'jnone)
(define (AppRendererShaderUpdaterFactory.jstatic_instanceC)
  (JR.clinitChain ShaderUpdater%)
  (when (eq? AppRendererShaderUpdaterFactory.jcell_instanceC 'jnone) (set! AppRendererShaderUpdaterFactory.jcell_instanceC (AppRendererShaderUpdaterFactory.jnew_0)))
  AppRendererShaderUpdaterFactory.jcell_instanceC)
(define (AppRendererShaderUpdaterFactory.jsetstatic_instanceC value)
  (JR.clinitChain ShaderUpdater%) (set! AppRendererShaderUpdaterFactory.jcell_instanceC value))

(define (AppRendererShaderUpdaterFactory.jinit_0 this)
  (ShaderUpdater.jinit_0 this)
    (set-field! f_NULL_SHADER_COMPOSITE_ARRAY this (JR.newArray JR.null 0))
    (set-field! f_shaderCompositeArray this (JR.get-field f_NULL_SHADER_COMPOSITE_ARRAY this))
    (set-field! f_shaderOpenGLProcessorArray this (JR.newArray JR.null 0))
  (void))
(define (AppRendererShaderUpdaterFactory.jnew_0)
  (JR.clinitChain ShaderUpdater%)
  (define this (new AppRendererShaderUpdaterFactory% [jclass "AppRendererShaderUpdaterFactory"]))
  (AppRendererShaderUpdaterFactory.jinit_0 this)
  this)

(define (AppRendererShaderUpdaterFactory.jm_getInstance_0)
  (JR.clinitChain ShaderUpdater%)
    (let ()
      (let/ec jreturn
        (jreturn (AppRendererShaderUpdaterFactory.jstatic_instanceC)))))



