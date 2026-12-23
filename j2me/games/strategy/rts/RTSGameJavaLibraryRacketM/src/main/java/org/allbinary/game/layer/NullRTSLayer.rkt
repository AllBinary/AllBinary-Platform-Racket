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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./NullPathFindingLayer.rkt"
  "./RTSPlayerLayerInterface.rkt")
(lazy-require ["../../../../org/allbinary/game/input/form/NullRTSFormInputFactory.rkt" (NullRTSFormInputFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./NullPathFindingLayer.rkt"))
(provide (all-from-out "./RTSPlayerLayerInterface.rkt"))

(define NullRTSLayer%
  (class NullPathFindingLayer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.NullRTSLayer")
    (define/override (jm_getName_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_processInput_1 _layerManager)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_initInputProcessors_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getGameNotificationHud_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getCurrentScrollSelectionForm_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_setCurrentScrollSelectionForm_1 _currentScrollSelectionForm)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getBuildingScrollSelectionForm_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getPlayerGameInput_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_onEvent_1 _eventObject)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_onDestroyed_1 _destroyedEvent)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_processTick_1 _allBinaryLayerManager)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getCapital_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getRTSFormInput_0)
    (let ()
      (let/ec jreturn
        (jreturn (NullRTSFormInputFactory.jm_getInstance_0)))))
    (define/public (jm_add_1 _sound)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getPlayerOwnedRTSLayers_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_implmentsArtificialIntelligenceCompositeInterface_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (NullRTSLayer.jclassValue) NullRTSLayer%)
(JR.registerType "NullRTSLayer" NullRTSLayer%)

(JR.registerClass! NullRTSLayer% NullPathFindingLayer% #f)

(define NullRTSLayer.jcell_NULL_RTS_LAYER 'jnone)
(define (NullRTSLayer.jstatic_NULL_RTS_LAYER)
  (JR.clinitChain NullPathFindingLayer%)
  (when (eq? NullRTSLayer.jcell_NULL_RTS_LAYER 'jnone) (set! NullRTSLayer.jcell_NULL_RTS_LAYER (NullRTSLayer.jnew_0)))
  NullRTSLayer.jcell_NULL_RTS_LAYER)
(define (NullRTSLayer.jsetstatic_NULL_RTS_LAYER value)
  (JR.clinitChain NullPathFindingLayer%) (set! NullRTSLayer.jcell_NULL_RTS_LAYER value))

(define (NullRTSLayer.jinit_0 this)
  (NullPathFindingLayer.jinit_0 this)
  (void))
(define (NullRTSLayer.jnew_0)
  (JR.clinitChain NullPathFindingLayer%)
  (define this (new NullRTSLayer% [jclass "NullRTSLayer"]))
  (NullRTSLayer.jinit_0 this)
  this)



