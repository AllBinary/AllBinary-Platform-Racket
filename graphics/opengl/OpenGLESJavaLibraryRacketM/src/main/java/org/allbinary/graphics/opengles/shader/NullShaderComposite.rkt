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
  "./ShaderComposite.rkt")
(lazy-require ["../../../../../org/allbinary/graphics/opengles/NullOpenGLProcessorFactory.rkt" (NullOpenGLProcessorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/opengles/OpenGLCapabilities.rkt" (OpenGLCapabilities.jm_getInstance_0)])
(lazy-require ["./Shader.rkt" (Shader.jnew_0)])
(lazy-require ["./CompositeShaderUpdater.rkt" (CompositeShaderUpdater.jm_getInstance_0)])
(lazy-require ["./ShaderInitializer.rkt" (ShaderInitializer.jm_getInstance_0)])
(lazy-require ["./ModelViewProjection.rkt" (ModelViewProjection.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ShaderComposite.rkt"))

(define NullShaderComposite%
  (class ShaderComposite%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.shader.NullShaderComposite")))
(define (NullShaderComposite.jclassValue) NullShaderComposite%)
(JR.registerType "NullShaderComposite" NullShaderComposite%)

(JR.registerClass! NullShaderComposite% ShaderComposite% #f)

(define NullShaderComposite.jcell_instance 'jnone)
(define (NullShaderComposite.jstatic_instance)
  (JR.clinitChain ShaderComposite%)
  (when (eq? NullShaderComposite.jcell_instance 'jnone) (set! NullShaderComposite.jcell_instance (let* (
      [janon_m1 (lambda (janonSelf _gl) (let ([this janonSelf])
    (let ()
      (let/ec jreturn (void)))))]
      [janon (new (class NullShaderComposite% (super-new)
        (define/override (jm_init_1 _gl) (janon_m1 this _gl))) [jclass "NullShaderComposite"])])
    (JR.clinitChain NullShaderComposite%)
    (NullShaderComposite.jinit_8 janon (JR.get-field f_VERSION_2_0 (OpenGLCapabilities.jm_getInstance_0)) (vector (Shader.jnew_0) (Shader.jnew_0)) (CompositeShaderUpdater.jm_getInstance_0) (ShaderInitializer.jm_getInstance_0) (ModelViewProjection.jm_getInstance_0) (NullOpenGLProcessorFactory.jm_getInstance_0) (NullOpenGLProcessorFactory.jm_getInstance_0) (NullOpenGLProcessorFactory.jm_getInstance_0))
    janon)))
  NullShaderComposite.jcell_instance)
(define (NullShaderComposite.jsetstatic_instance value)
  (JR.clinitChain ShaderComposite%) (set! NullShaderComposite.jcell_instance value))

(define (NullShaderComposite.jinit_8 this _requiresOpenGLVersion _shaderArray _compositeShaderUpdater _shaderInitializer _modelViewProjection _colorOpenGLProcessor _vertexOpenGLProcessor _disableProgramShaderOpenGLProcessor)
  (ShaderComposite.jinit_8 this _requiresOpenGLVersion _shaderArray _compositeShaderUpdater _shaderInitializer _modelViewProjection _colorOpenGLProcessor _vertexOpenGLProcessor _disableProgramShaderOpenGLProcessor)
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_useProgramShaderOpenGLProcessor this (NullOpenGLProcessorFactory.jm_getInstance_0)))))
(define (NullShaderComposite.jnew_8 _requiresOpenGLVersion _shaderArray _compositeShaderUpdater _shaderInitializer _modelViewProjection _colorOpenGLProcessor _vertexOpenGLProcessor _disableProgramShaderOpenGLProcessor)
  (JR.clinitChain ShaderComposite%)
  (define this (new NullShaderComposite% [jclass "NullShaderComposite"]))
  (NullShaderComposite.jinit_8 this _requiresOpenGLVersion _shaderArray _compositeShaderUpdater _shaderInitializer _modelViewProjection _colorOpenGLProcessor _vertexOpenGLProcessor _disableProgramShaderOpenGLProcessor)
  this)

(define (NullShaderComposite.jm_getInstance_0)
  (JR.clinitChain ShaderComposite%)
    (let ()
      (let/ec jreturn
        (jreturn (NullShaderComposite.jstatic_instance)))))



