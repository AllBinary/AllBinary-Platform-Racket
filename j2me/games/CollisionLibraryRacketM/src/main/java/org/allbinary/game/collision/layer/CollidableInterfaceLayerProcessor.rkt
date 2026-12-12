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
;; package org.allbinary.game.collision.layer

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/layer/LayerProcessor.rkt")
(lazy-require ["./CollidableInterfaceLayerManager.rkt" (CollidableInterfaceLayerManager.jnew_0)])
(lazy-require ["./AllBinaryCollisionManager.rkt" (AllBinaryCollisionManager.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/layer/LayerProcessor.rkt"))

(define CollidableInterfaceLayerProcessor%
  (class LayerProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.collision.layer.CollidableInterfaceLayerProcessor")
    (define/override (jm_processAt_3 _allBinaryLayerManager _layerInterface _index)
    (let ([_collidableInterfaceCompositeInterface JR.null])
      (let/ec jreturn
        (set! _collidableInterfaceCompositeInterface _layerInterface)
        (when (JR.send (JR.send _collidableInterfaceCompositeInterface jm_getCollidableInferface_0) jm_isCollidable_1 _collidableInterfaceCompositeInterface)
            (begin
            (JR.send (AllBinaryCollisionManager.jm_getInstance_0) jm_process_3 (JR.send this jm_getLayerManager_0) _collidableInterfaceCompositeInterface _index))))))
    (define/override (jm_isProcessorLayer_1 _layerInterface)
    (let ()
      (let/ec jreturn
        (if (JR.send _layerInterface jm_implmentsCollidableInterface_0)
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))))
(define (CollidableInterfaceLayerProcessor.jclassValue) CollidableInterfaceLayerProcessor%)
(JR.registerType "CollidableInterfaceLayerProcessor" CollidableInterfaceLayerProcessor%)

(JR.registerClass! CollidableInterfaceLayerProcessor% LayerProcessor% #f)

(define (CollidableInterfaceLayerProcessor.jinit_0 this)
  (LayerProcessor.jinit_1 this (CollidableInterfaceLayerManager.jnew_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (CollidableInterfaceLayerProcessor.jnew_0)
  (JR.clinitChain LayerProcessor%)
  (define this (new CollidableInterfaceLayerProcessor% [jclass "CollidableInterfaceLayerProcessor"]))
  (CollidableInterfaceLayerProcessor.jinit_0 this)
  this)



