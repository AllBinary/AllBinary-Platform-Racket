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
  "../../../../../allbinary_java.rkt")
(lazy-require ["./ShaderManager.rkt" (ShaderManager.jnew_2)])
(provide (all-defined-out))

(define LoadedShaderManager%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.shader.LoadedShaderManager")))
(define (LoadedShaderManager.jclassValue) LoadedShaderManager%)
(JR.registerType "LoadedShaderManager" LoadedShaderManager%)

(define LoadedShaderManager.jcell_instance 'jnone)
(define (LoadedShaderManager.jstatic_instance)
  (when (eq? LoadedShaderManager.jcell_instance 'jnone) (set! LoadedShaderManager.jcell_instance (ShaderManager.jnew_2 (JR.i32 (- 1)) (JR.i32 (- 1)))))
  LoadedShaderManager.jcell_instance)
(define (LoadedShaderManager.jsetstatic_instance value) (set! LoadedShaderManager.jcell_instance value))

(define (LoadedShaderManager.jinit_0 this)
  (void))
(define (LoadedShaderManager.jnew_0)
  (define this (new LoadedShaderManager% [jclass "LoadedShaderManager"]))
  (LoadedShaderManager.jinit_0 this)
  this)

(define (LoadedShaderManager.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (LoadedShaderManager.jstatic_instance)))))



