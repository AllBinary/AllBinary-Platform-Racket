#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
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
;; package org.allbinary.ai

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../org/allbinary/layer/LayerManager.rkt")
(lazy-require ["../../../org/allbinary/layer/LayerManagerNoDebug.rkt" (LayerManagerNoDebug.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../org/allbinary/layer/LayerManager.rkt"))

(define OptimizedArtificialIntelligenceLayerManager%
  (class LayerManager%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.ai.OptimizedArtificialIntelligenceLayerManager")))
(define (OptimizedArtificialIntelligenceLayerManager.jclassValue) OptimizedArtificialIntelligenceLayerManager%)
(JR.registerType "OptimizedArtificialIntelligenceLayerManager" OptimizedArtificialIntelligenceLayerManager%)

(JR.registerClass! OptimizedArtificialIntelligenceLayerManager% LayerManager% #f)

(define (OptimizedArtificialIntelligenceLayerManager.jinit_0 this)
  (LayerManager.jinit_1 this (LayerManagerNoDebug.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (OptimizedArtificialIntelligenceLayerManager.jnew_0)
  (JR.clinitChain LayerManager%)
  (define this (new OptimizedArtificialIntelligenceLayerManager% [jclass "OptimizedArtificialIntelligenceLayerManager"]))
  (OptimizedArtificialIntelligenceLayerManager.jinit_0 this)
  this)



