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
;; package org.allbinary.media.graphics.geography.map.racetrack

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../javax/microedition/lcdui/game/TiledLayer.rkt" (TiledLayer.jnew_5)])
(provide (all-defined-out))

(define TiledLayerFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.TiledLayerFactory")
    (define/public (jm_getInstance_1 _raceTrackData)
    (let ([_mapArray JR.null])
      (let/ec jreturn
        (set! _mapArray (JR.send _raceTrackData jm_getMapArray_0))
        (jreturn (TiledLayer.jnew_5 (JR.length (vector-ref _mapArray 0)) (JR.length _mapArray) (JR.send _raceTrackData jm_getTileSetImage_0) (JR.send _raceTrackData jm_getCellWidth_0) (JR.send _raceTrackData jm_getCellHeight_0))))))
    (define/public (jm_getMiniInstance_1 _raceTrackData)
    (let ([_mapArray JR.null])
      (let/ec jreturn
        (set! _mapArray (JR.send _raceTrackData jm_getMapArray_0))
        (jreturn (TiledLayer.jnew_5 (JR.length (vector-ref _mapArray 0)) (JR.length _mapArray) (JR.send _raceTrackData jm_getMiniTileSetImage_0) (JR.send _raceTrackData jm_getMiniCellWidth_0) (JR.send _raceTrackData jm_getMiniCellHeight_0))))))))
(define (TiledLayerFactory.jclassValue) TiledLayerFactory%)
(JR.registerType "TiledLayerFactory" TiledLayerFactory%)

(define (TiledLayerFactory.jinit_0 this)
  (void))
(define (TiledLayerFactory.jnew_0)
  (define this (new TiledLayerFactory% [jclass "TiledLayerFactory"]))
  (TiledLayerFactory.jinit_0 this)
  this)



