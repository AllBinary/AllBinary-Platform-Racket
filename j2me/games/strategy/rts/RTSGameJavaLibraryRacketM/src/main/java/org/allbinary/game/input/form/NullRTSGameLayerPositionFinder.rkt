#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2003 AllBinary 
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
(lazy-require ["../../../../../org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory.rkt" (DropCellPositionHistory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/input/LayerPositionFinderInterface.rkt"))

(define NullRTSGameLayerPositionFinder%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.form.NullRTSGameLayerPositionFinder")
    (define/public (jm_getLayerInterface_1 _geographicMapCellPosition)
    (let ([_layerInterface JR.null])
      (let/ec jreturn
        (set! _layerInterface (JR.send (DropCellPositionHistory.jm_getInstance_0) jm_getLayerInterface_1 _geographicMapCellPosition))
        (jreturn _layerInterface))))))
(define (NullRTSGameLayerPositionFinder.jclassValue) NullRTSGameLayerPositionFinder%)
(JR.registerType "NullRTSGameLayerPositionFinder" NullRTSGameLayerPositionFinder%)

(define NullRTSGameLayerPositionFinder.jcell_instance 'jnone)
(define (NullRTSGameLayerPositionFinder.jstatic_instance)
  (when (eq? NullRTSGameLayerPositionFinder.jcell_instance 'jnone) (set! NullRTSGameLayerPositionFinder.jcell_instance (NullRTSGameLayerPositionFinder.jnew_0)))
  NullRTSGameLayerPositionFinder.jcell_instance)
(define (NullRTSGameLayerPositionFinder.jsetstatic_instance value) (set! NullRTSGameLayerPositionFinder.jcell_instance value))

(define (NullRTSGameLayerPositionFinder.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (NullRTSGameLayerPositionFinder.jnew_0)
  (define this (new NullRTSGameLayerPositionFinder% [jclass "NullRTSGameLayerPositionFinder"]))
  (NullRTSGameLayerPositionFinder.jinit_0 this)
  this)

(define (NullRTSGameLayerPositionFinder.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (NullRTSGameLayerPositionFinder.jstatic_instance)))))



