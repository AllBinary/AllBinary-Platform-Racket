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
;; package org.allbinary.game.combat.destroy

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/layer/BasicLayerProcessor.rkt")
(lazy-require ["../../../../../org/allbinary/game/combat/destroy/event/DestroyEventCircularStaticPool.rkt" (DestroyEventCircularStaticPool.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/combat/destroy/event/DestroyedEventHandler.rkt" (DestroyedEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/layer/BasicLayerProcessor.rkt"))

(define DestroyedLayerProcessor%
  (class BasicLayerProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.combat.destroy.DestroyedLayerProcessor")
    (define/override (jm_process_1 _allBinaryLayerManager)
    (let ([_list JR.null][_size JR.null][_destroyedEventHandler JR.null][_destroyEventCircularStaticPool JR.null][_destroyedEvent JR.null][_layerInterface JR.null][_layerInterfaceCanBeNull JR.null][_commonStrings JR.null][_index JR.null])
      (let/ec jreturn
        (set! _list (JR.send this jm_getList_0))
        (set! _size (JR.send _list jm_size_0))
        (set! _destroyedEventHandler (DestroyedEventHandler.jm_getInstance_0))
        (set! _destroyEventCircularStaticPool (DestroyEventCircularStaticPool.jm_getInstance_0))
        (set! _destroyedEvent JR.null)
        (set! _layerInterface JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _layerInterfaceCanBeNull (vector-ref (JR.get-field f_objectArray _list) _index))
            (if (not (JR.null? _layerInterfaceCanBeNull))
                (begin
                (set! _layerInterface _layerInterfaceCanBeNull)
                (JR.send _allBinaryLayerManager jm_remove_1 _layerInterface)
                (set! _destroyedEvent (JR.send _destroyEventCircularStaticPool jm_getInstanceForLayer_1 _layerInterface))
                (JR.send _destroyedEventHandler jm_fireEvent_1 _destroyedEvent)
                (JR.send _layerInterface jm_release_0))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send _list jm_clear_0))))))
(define (DestroyedLayerProcessor.jclassValue) DestroyedLayerProcessor%)
(JR.registerType "DestroyedLayerProcessor" DestroyedLayerProcessor%)

(JR.registerClass! DestroyedLayerProcessor% BasicLayerProcessor% #f)

(define DestroyedLayerProcessor.jcell_DESTROYED_LAYER_PROCESSOR 'jnone)
(define (DestroyedLayerProcessor.jstatic_DESTROYED_LAYER_PROCESSOR)
  (JR.clinitChain BasicLayerProcessor%)
  (when (eq? DestroyedLayerProcessor.jcell_DESTROYED_LAYER_PROCESSOR 'jnone) (set! DestroyedLayerProcessor.jcell_DESTROYED_LAYER_PROCESSOR (BasicLayerProcessor.jstatic_NULL_LAYER_PROCESSOR)))
  DestroyedLayerProcessor.jcell_DESTROYED_LAYER_PROCESSOR)
(define (DestroyedLayerProcessor.jsetstatic_DESTROYED_LAYER_PROCESSOR value)
  (JR.clinitChain BasicLayerProcessor%) (set! DestroyedLayerProcessor.jcell_DESTROYED_LAYER_PROCESSOR value))

(define (DestroyedLayerProcessor.jinit_0 this)
  (BasicLayerProcessor.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (DestroyedLayerProcessor.jnew_0)
  (JR.clinitChain BasicLayerProcessor%)
  (define this (new DestroyedLayerProcessor% [jclass "DestroyedLayerProcessor"]))
  (DestroyedLayerProcessor.jinit_0 this)
  this)

(define (DestroyedLayerProcessor.jm_init_0)
  (JR.clinitChain BasicLayerProcessor%)
    (let ()
      (let/ec jreturn
        (set! DestroyedLayerProcessor.jcell_DESTROYED_LAYER_PROCESSOR (DestroyedLayerProcessor.jnew_0)))))

(define (DestroyedLayerProcessor.jm_getInstance_0)
  (JR.clinitChain BasicLayerProcessor%)
    (let ()
      (let/ec jreturn
        (jreturn (DestroyedLayerProcessor.jstatic_DESTROYED_LAYER_PROCESSOR)))))



