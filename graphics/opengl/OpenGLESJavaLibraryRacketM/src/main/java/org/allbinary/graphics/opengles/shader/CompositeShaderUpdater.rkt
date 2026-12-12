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
(lazy-require ["../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["./ShaderStrings.rkt" (ShaderStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ShaderUpdater.rkt"))

(define CompositeShaderUpdater%
  (class ShaderUpdater%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.shader.CompositeShaderUpdater")
    (field [f_commonSeps JR.null])
    (field [f_shaderStrings JR.null])
    (field [f_uniformBlockHandleArray JR.null])
    (field [f_uniformBlockArray JR.null])
    (field [f_uniformHandleArray JR.null])
    (field [f_uniformArray JR.null])
    (field [f_attributeHandleArray JR.null])
    (field [f_attributeArray JR.null])
    (define/public (jm_onSurfaceCreated_3 _gl _eglConfig _programHandle)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_onSurfaceDestroyed_1 _gl)
    (let ()
      (let/ec jreturn (void))))))
(define (CompositeShaderUpdater.jclassValue) CompositeShaderUpdater%)
(JR.registerType "CompositeShaderUpdater" CompositeShaderUpdater%)

(JR.registerClass! CompositeShaderUpdater% ShaderUpdater% #f)

(define CompositeShaderUpdater.jcell_instanceC 'jnone)
(define (CompositeShaderUpdater.jstatic_instanceC)
  (JR.clinitChain ShaderUpdater%)
  (when (eq? CompositeShaderUpdater.jcell_instanceC 'jnone) (set! CompositeShaderUpdater.jcell_instanceC (CompositeShaderUpdater.jnew_4 (JR.send (StringUtil.jm_getInstance_0) jm_getArrayInstance_0) (JR.send (StringUtil.jm_getInstance_0) jm_getArrayInstance_0) (JR.send (StringUtil.jm_getInstance_0) jm_getArrayInstance_0) (JR.get-field f_NULL_INT_ARRAY (NullUtil.jm_getInstance_0)))))
  CompositeShaderUpdater.jcell_instanceC)
(define (CompositeShaderUpdater.jsetstatic_instanceC value)
  (JR.clinitChain ShaderUpdater%) (set! CompositeShaderUpdater.jcell_instanceC value))

(define (CompositeShaderUpdater.jinit_4 this _uniformBlockArray _uniformArray _attributeArray _attributeHandleArray)
  (ShaderUpdater.jinit_0 this)
    (set-field! f_commonSeps this (CommonSeps.jm_getInstance_0))
    (set-field! f_shaderStrings this (ShaderStrings.jm_getInstance_0))
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_uniformBlockArray this _uniformBlockArray)
        (JR.set-field! f_uniformBlockHandleArray this (JR.newTypedArray #\I 0 (JR.length (JR.get-field f_uniformBlockArray this))))
        (JR.set-field! f_uniformArray this _uniformArray)
        (JR.set-field! f_uniformHandleArray this (JR.newTypedArray #\I 0 (JR.length (JR.get-field f_uniformArray this))))
        (JR.set-field! f_attributeArray this _attributeArray)
        (JR.set-field! f_attributeHandleArray this _attributeHandleArray))))
(define (CompositeShaderUpdater.jnew_4 _uniformBlockArray _uniformArray _attributeArray _attributeHandleArray)
  (JR.clinitChain ShaderUpdater%)
  (define this (new CompositeShaderUpdater% [jclass "CompositeShaderUpdater"]))
  (CompositeShaderUpdater.jinit_4 this _uniformBlockArray _uniformArray _attributeArray _attributeHandleArray)
  this)

(define (CompositeShaderUpdater.jm_getInstance_0)
  (JR.clinitChain ShaderUpdater%)
    (let ()
      (let/ec jreturn
        (jreturn (CompositeShaderUpdater.jstatic_instanceC)))))



