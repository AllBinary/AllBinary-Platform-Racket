#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2006 AllBinary 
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
;; package org.allbinary.game.input.form

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/input/LayerPositionFinderInterface.rkt")
(lazy-require ["../../../../../org/allbinary/game/layer/waypoint/WaypointCellPositionHistory.rkt" (WaypointCellPositionHistory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/layer/AllBinaryLayer.rkt" (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER)])
(lazy-require ["../../../../../org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory.rkt" (DropCellPositionHistory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/input/LayerPositionFinderInterface.rkt"))

(define AdvancedRTSGameLayerPositionFinder%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.form.AdvancedRTSGameLayerPositionFinder")
    (define/public (jm_getLayerInterface_1 _geographicMapCellPosition)
    (let ([_layerInterface JR.null])
      (let/ec jreturn
        (set! _layerInterface (JR.send (DropCellPositionHistory.jm_getInstance_0) jm_getLayerInterface_1 _geographicMapCellPosition))
        (when (eq? _layerInterface (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER))
            (begin
            (set! _layerInterface (JR.send (WaypointCellPositionHistory.jm_getInstance_0) jm_getLayerInterface_1 _geographicMapCellPosition))))
        (jreturn _layerInterface))))))
(define (AdvancedRTSGameLayerPositionFinder.jclassValue) AdvancedRTSGameLayerPositionFinder%)
(JR.registerType "AdvancedRTSGameLayerPositionFinder" AdvancedRTSGameLayerPositionFinder%)

(define AdvancedRTSGameLayerPositionFinder.jcell_instance 'jnone)
(define (AdvancedRTSGameLayerPositionFinder.jstatic_instance)
  (when (eq? AdvancedRTSGameLayerPositionFinder.jcell_instance 'jnone) (set! AdvancedRTSGameLayerPositionFinder.jcell_instance (AdvancedRTSGameLayerPositionFinder.jnew_0)))
  AdvancedRTSGameLayerPositionFinder.jcell_instance)
(define (AdvancedRTSGameLayerPositionFinder.jsetstatic_instance value) (set! AdvancedRTSGameLayerPositionFinder.jcell_instance value))

(define (AdvancedRTSGameLayerPositionFinder.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (AdvancedRTSGameLayerPositionFinder.jnew_0)
  (define this (new AdvancedRTSGameLayerPositionFinder% [jclass "AdvancedRTSGameLayerPositionFinder"]))
  (AdvancedRTSGameLayerPositionFinder.jinit_0 this)
  this)

(define (AdvancedRTSGameLayerPositionFinder.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AdvancedRTSGameLayerPositionFinder.jstatic_instance)))))



