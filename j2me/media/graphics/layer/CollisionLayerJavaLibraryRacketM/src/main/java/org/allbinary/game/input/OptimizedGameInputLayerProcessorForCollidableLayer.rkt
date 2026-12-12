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
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/layer/LayerProcessor.rkt")
(lazy-require ["./OptimizedGameInputLayerManager.rkt" (OptimizedGameInputLayerManager.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/layer/LayerProcessor.rkt"))

(define OptimizedGameInputLayerProcessorForCollidableLayer%
  (class LayerProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer")
    (define/override (jm_processAt_3 _allBinaryLayerManager _layerInterface _index)
    (let ([_gameInputInterface JR.null])
      (let/ec jreturn
        (set! _gameInputInterface _layerInterface)
        (JR.send _gameInputInterface jm_processInput_1 _allBinaryLayerManager))))
    (define/override (jm_isProcessorLayer_1 _layerInterface)
    (let ()
      (let/ec jreturn
        (if (JR.send _layerInterface jm_implmentsGameInputInterface_0)
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))))
(define (OptimizedGameInputLayerProcessorForCollidableLayer.jclassValue) OptimizedGameInputLayerProcessorForCollidableLayer%)
(JR.registerType "OptimizedGameInputLayerProcessorForCollidableLayer" OptimizedGameInputLayerProcessorForCollidableLayer%)

(JR.registerClass! OptimizedGameInputLayerProcessorForCollidableLayer% LayerProcessor% #f)

(define (OptimizedGameInputLayerProcessorForCollidableLayer.jinit_0 this)
  (LayerProcessor.jinit_1 this (OptimizedGameInputLayerManager.jnew_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (OptimizedGameInputLayerProcessorForCollidableLayer.jnew_0)
  (JR.clinitChain LayerProcessor%)
  (define this (new OptimizedGameInputLayerProcessorForCollidableLayer% [jclass "OptimizedGameInputLayerProcessorForCollidableLayer"]))
  (OptimizedGameInputLayerProcessorForCollidableLayer.jinit_0 this)
  this)



