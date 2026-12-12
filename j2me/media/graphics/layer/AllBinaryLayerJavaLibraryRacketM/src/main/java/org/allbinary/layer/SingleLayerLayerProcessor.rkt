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
;; package org.allbinary.layer

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "./LayerProcessor.rkt")
(lazy-require ["./SingleLayerLayerManager.rkt" (SingleLayerLayerManager.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./LayerProcessor.rkt"))

(define SingleLayerLayerProcessor%
  (class LayerProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.layer.SingleLayerLayerProcessor")
    (define/override (jm_process_1 _allBinaryLayerManager)
    (let ([_layerManager JR.null])
      (let/ec jreturn
        (set! _layerManager (JR.send this jm_getLayerManager_0))
        (JR.send this jm_processAt_3 _allBinaryLayerManager (JR.send _layerManager jm_getLayerAt_1 0) 0))))))
(define (SingleLayerLayerProcessor.jclassValue) SingleLayerLayerProcessor%)
(JR.registerType "SingleLayerLayerProcessor" SingleLayerLayerProcessor%)

(JR.registerClass! SingleLayerLayerProcessor% LayerProcessor% #f)

(define (SingleLayerLayerProcessor.jinit_0 this)
  (LayerProcessor.jinit_1 this (SingleLayerLayerManager.jnew_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (SingleLayerLayerProcessor.jnew_0)
  (JR.clinitChain LayerProcessor%)
  (define this (new SingleLayerLayerProcessor% [jclass "SingleLayerLayerProcessor"]))
  (SingleLayerLayerProcessor.jinit_0 this)
  this)



