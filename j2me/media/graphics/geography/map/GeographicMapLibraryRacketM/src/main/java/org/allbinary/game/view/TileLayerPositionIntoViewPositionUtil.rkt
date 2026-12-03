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
;; package org.allbinary.game.view

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define TileLayerPositionIntoViewPositionUtil%
  (class JObject%
    (super-new)))
(define (TileLayerPositionIntoViewPositionUtil.jclassValue) TileLayerPositionIntoViewPositionUtil%)

(define (TileLayerPositionIntoViewPositionUtil.jinit_0 this)
  (void))
(define (TileLayerPositionIntoViewPositionUtil.jnew_0)
  (define this (new TileLayerPositionIntoViewPositionUtil% [jclass "TileLayerPositionIntoViewPositionUtil"]))
  (TileLayerPositionIntoViewPositionUtil.jinit_0 this)
  this)

(define (TileLayerPositionIntoViewPositionUtil.jm_init_2 _gameCanvasInterface _viewPosition)
    (let ([_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null][_tiledLayer JR.null])
      (let/ec jreturn
        (set! _geographicMapCompositeInterface (send _gameCanvasInterface jm_getLayerManager_0))
        (set! _geographicMapInterface (vector-ref (send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
        (set! _tiledLayer (send _geographicMapInterface jm_getAllBinaryTiledLayer_0))
        (send _viewPosition jm_setTiledLayer_1 _tiledLayer))))



