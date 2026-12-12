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
  "./CompositeShaderUpdater.rkt")
(provide (all-defined-out))
(provide (all-from-out "./CompositeShaderUpdater.rkt"))

(define SimpleCompositeShaderUpdater%
  (class CompositeShaderUpdater%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.shader.SimpleCompositeShaderUpdater")))
(define (SimpleCompositeShaderUpdater.jclassValue) SimpleCompositeShaderUpdater%)
(JR.registerType "SimpleCompositeShaderUpdater" SimpleCompositeShaderUpdater%)

(JR.registerClass! SimpleCompositeShaderUpdater% CompositeShaderUpdater% #f)

(define (SimpleCompositeShaderUpdater.jinit_4 this _uniformBlockArray _uniformArray _attributeArray _attributeHandleArray)
  (CompositeShaderUpdater.jinit_4 this _uniformBlockArray _uniformArray _attributeArray _attributeHandleArray)
    (let ()
      (let/ec jreturn
        (void))))
(define (SimpleCompositeShaderUpdater.jnew_4 _uniformBlockArray _uniformArray _attributeArray _attributeHandleArray)
  (JR.clinitChain CompositeShaderUpdater%)
  (define this (new SimpleCompositeShaderUpdater% [jclass "SimpleCompositeShaderUpdater"]))
  (SimpleCompositeShaderUpdater.jinit_4 this _uniformBlockArray _uniformArray _attributeArray _attributeHandleArray)
  this)



