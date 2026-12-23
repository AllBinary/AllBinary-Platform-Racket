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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/media/graphics/geography/map/racetrack/AllBinaryTiledLayerFactoryInterface.rkt")
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/graphics/geography/map/racetrack/TiledLayerFactory.rkt" (TiledLayerFactory.jnew_0)])
(lazy-require ["./AllBinaryJ2METiledLayer.rkt" (AllBinaryJ2METiledLayer.jnew_4)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/media/graphics/geography/map/racetrack/AllBinaryTiledLayerFactoryInterface.rkt"))

(define AllBinaryTiledLayerFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.AllBinaryTiledLayerFactory")
    (define/public (jm_getInstance_2 _raceTrackInfo _raceTrackData)
    (let ([_allbinaryTiledLayer JR.null][_tiledLayer JR.null])
      (let/ec jreturn
        (set! _allbinaryTiledLayer JR.null)
        (set! _tiledLayer (JR.send (TiledLayerFactory.jnew_0) jm_getInstance_1 _raceTrackData))
        (set! _allbinaryTiledLayer (AllBinaryJ2METiledLayer.jnew_4 (JR.send _raceTrackData jm_getId_0) _tiledLayer (JR.send _raceTrackData jm_getMapArray_0) (JR.valueCall (JR.get-field f_RED (BasicColorFactory.jm_getInstance_0)) 'jm_intValue_0)))
        (JR.send _allbinaryTiledLayer jm_setCells_1 (JR.send _raceTrackData jm_getMapArray_0))
        (jreturn _allbinaryTiledLayer))))
    (define/public (jm_getMiniInstance_1 _raceTrackData)
    (let ([_smallIntegerSingletonFactory JR.null][_tiledLayer JR.null][_allbinaryTiledLayer JR.null])
      (let/ec jreturn
        (set! _smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
        (set! _tiledLayer (JR.send (TiledLayerFactory.jnew_0) jm_getMiniInstance_1 _raceTrackData))
        (set! _allbinaryTiledLayer (AllBinaryJ2METiledLayer.jnew_4 (JR.send _smallIntegerSingletonFactory jm_getAt_1 (JR.i32 (+ (JR.i32 (+ (JR.valueCall (JR.send _raceTrackData jm_getId_0) 'jm_intValue_0) 100)) 1))) _tiledLayer (JR.send _raceTrackData jm_getMapArray_0) (JR.valueCall (JR.get-field f_RED (BasicColorFactory.jm_getInstance_0)) 'jm_intValue_0)))
        (JR.send _allbinaryTiledLayer jm_setCells_1 (JR.send _raceTrackData jm_getMapArray_0))
        (jreturn _allbinaryTiledLayer))))))
(define (AllBinaryTiledLayerFactory.jclassValue) AllBinaryTiledLayerFactory%)
(JR.registerType "AllBinaryTiledLayerFactory" AllBinaryTiledLayerFactory%)

(define (AllBinaryTiledLayerFactory.jinit_0 this)
  (void))
(define (AllBinaryTiledLayerFactory.jnew_0)
  (define this (new AllBinaryTiledLayerFactory% [jclass "AllBinaryTiledLayerFactory"]))
  (AllBinaryTiledLayerFactory.jinit_0 this)
  this)



