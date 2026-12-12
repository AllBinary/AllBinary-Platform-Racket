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
(provide (all-defined-out))

(define ShaderStrings%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.shader.ShaderStrings")
    (field [f_NO_PROGRAM_HANDLE JR.null])
    (field [f_UNIFORM_BLOCK_HANDLE JR.null])
    (field [f_UNIFORM_HANDLE JR.null])
    (field [f_UNIFORM_ATTRIBUTE_HANDLE JR.null])))
(define (ShaderStrings.jclassValue) ShaderStrings%)
(JR.registerType "ShaderStrings" ShaderStrings%)

(define ShaderStrings.jcell_instance 'jnone)
(define (ShaderStrings.jstatic_instance)
  (when (eq? ShaderStrings.jcell_instance 'jnone) (set! ShaderStrings.jcell_instance (ShaderStrings.jnew_0)))
  ShaderStrings.jcell_instance)
(define (ShaderStrings.jsetstatic_instance value) (set! ShaderStrings.jcell_instance value))

(define (ShaderStrings.jinit_0 this)
    (set-field! f_NO_PROGRAM_HANDLE this "No program handle")
    (set-field! f_UNIFORM_BLOCK_HANDLE this "Uniform Block Handle: ")
    (set-field! f_UNIFORM_HANDLE this "Uniform Handle: ")
    (set-field! f_UNIFORM_ATTRIBUTE_HANDLE this "Uniform Attribute Handle: ")
  (void))
(define (ShaderStrings.jnew_0)
  (define this (new ShaderStrings% [jclass "ShaderStrings"]))
  (ShaderStrings.jinit_0 this)
  this)

(define (ShaderStrings.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ShaderStrings.jstatic_instance)))))



