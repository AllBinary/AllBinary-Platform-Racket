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
;; package org.allbinary.game.tick

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/layer/LayerProcessor.rkt")
(lazy-require ["./TickableLayerManager.rkt" (TickableLayerManager.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/layer/LayerProcessor.rkt"))

(define TickableLayerProcessor%
  (class LayerProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.tick.TickableLayerProcessor")
    (define/override (jm_processAt_3 _allBinaryLayerManager _layerInterface _index)
    (let ([_tickableInterface JR.null])
      (let/ec jreturn
        (set! _tickableInterface _layerInterface)
        (JR.send _tickableInterface jm_processTick_1 _allBinaryLayerManager))))
    (define/override (jm_isProcessorLayer_1 _layerInterface)
    (let ()
      (let/ec jreturn
        (if (JR.send _layerInterface jm_implmentsTickableInterface_0)
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))))
(define (TickableLayerProcessor.jclassValue) TickableLayerProcessor%)
(JR.registerType "TickableLayerProcessor" TickableLayerProcessor%)

(JR.registerClass! TickableLayerProcessor% LayerProcessor% #f)

(define (TickableLayerProcessor.jinit_0 this)
  (LayerProcessor.jinit_1 this (TickableLayerManager.jnew_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (TickableLayerProcessor.jnew_0)
  (JR.clinitChain LayerProcessor%)
  (define this (new TickableLayerProcessor% [jclass "TickableLayerProcessor"]))
  (TickableLayerProcessor.jinit_0 this)
  this)



