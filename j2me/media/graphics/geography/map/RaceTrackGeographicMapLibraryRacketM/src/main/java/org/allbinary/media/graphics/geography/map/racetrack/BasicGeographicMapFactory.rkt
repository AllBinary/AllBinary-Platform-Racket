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
(lazy-require ["../../../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap.rkt" (BasicGeographicMap.jnew_9)])
(lazy-require ["../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPositionBaseFactory.rkt" (GeographicMapCellPositionBaseFactory.jnew_0)])
(provide (all-defined-out))

(define BasicGeographicMapFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.BasicGeographicMapFactory")
    (define/public (jm_getInstance_5 _raceTrackInfo _raceTrackData _tiledLayerFactoryInterface _geographicMapCellPositionFactoryInterface _geographicMapCellTypeFactory)
    (let ()
      (let/ec jreturn
        (jreturn (BasicGeographicMap.jnew_9 (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 (JR.i32 (+ (JR.i32 (+ (JR.valueCall (JR.send _raceTrackInfo jm_getId_0) 'jm_intValue_0) 100)) 1))) (JR.send _raceTrackInfo jm_getName_0) (JR.send _raceTrackData jm_getCellTypeIdToGeographicMapCellTypeArray_0) (JR.send _tiledLayerFactoryInterface jm_getMiniInstance_1 _raceTrackData) (JR.get-field f_CLEAR_COLOR (BasicColorFactory.jm_getInstance_0)) (JR.get-field f_CLEAR_COLOR (BasicColorFactory.jm_getInstance_0)) _geographicMapCellPositionFactoryInterface (GeographicMapCellPositionBaseFactory.jnew_0) _geographicMapCellTypeFactory)))))))
(define (BasicGeographicMapFactory.jclassValue) BasicGeographicMapFactory%)
(JR.registerType "BasicGeographicMapFactory" BasicGeographicMapFactory%)

(define (BasicGeographicMapFactory.jinit_0 this)
  (void))
(define (BasicGeographicMapFactory.jnew_0)
  (define this (new BasicGeographicMapFactory% [jclass "BasicGeographicMapFactory"]))
  (BasicGeographicMapFactory.jinit_0 this)
  this)



