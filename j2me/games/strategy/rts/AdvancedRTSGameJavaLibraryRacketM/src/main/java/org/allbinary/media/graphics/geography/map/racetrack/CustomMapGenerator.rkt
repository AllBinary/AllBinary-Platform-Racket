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
;; package org.allbinary.media.graphics.geography.map.racetrack

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "./CustomMapGeneratorBase.rkt")
(lazy-require ["../../../../../../../org/allbinary/game/layer/waypoint/WaypointLayer.rkt" (WaypointLayer.jm_getStaticType_0)])
(lazy-require ["../../../../../../../org/allbinary/layer/AllBinaryLayer.rkt" (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER)])
(lazy-require ["../../../../../../../org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory.rkt" (DropCellPositionHistory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./CustomMapGeneratorBase.rkt"))

(define CustomMapGenerator%
  (class CustomMapGeneratorBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.CustomMapGenerator")
    (field [f_customMapArray JR.null])
    (field [f_raceTrackGeographicMap JR.null])
    (field [f_geographicMapCellTypeFactory JR.null])
    (field [f_dropCellPositionHistory JR.null])
    (define/override (jm_copyMapIntoCustomMap_0)
    (let ([_mapArray JR.null][_startIndex2 JR.null][_index2 JR.null][_index JR.null])
      (let/ec jreturn
        (set! _mapArray (JR.send (JR.send (JR.get-field f_raceTrackGeographicMap this) jm_getRaceTrackData_0) jm_getMapArray_0))
        (set! _startIndex2 (JR.i32 (- (JR.length (vector-ref _mapArray 0)) 1)))
        (begin
            (set! _index (JR.i32 (- (JR.length _mapArray) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (begin
                (set! _index2 _startIndex2)
                (let/ec jbreak (let jloop () (when (>= _index2 0)
                    (let/ec jcontinue
                (vector-set! (vector-ref (JR.get-field f_customMapArray this) _index) _index2 (JR.send this jm_getCustomType_3 _index2 _index (vector-ref (vector-ref _mapArray _index) _index2))))
                    (set! _index2 (JR.i32 (- _index2 1))) (jloop))))))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))
    (define/override (jm_getCustomType_3 _column _row _currentType)
    (let ([_emptyType JR.null][_geographicMapCellPositionFactory JR.null][_cellPosition JR.null][_layer JR.null][_rtsLayer JR.null])
      (let/ec jreturn
        (set! _emptyType (JR.send (JR.get-field f_geographicMapCellTypeFactory this) jm_getEmptyType_0))
        (set! _geographicMapCellPositionFactory (JR.send (JR.get-field f_raceTrackGeographicMap this) jm_getGeographicMapCellPositionFactory_0))
        (set! _cellPosition (JR.send _geographicMapCellPositionFactory jm_getAt_2 _column _row))
        (when (JR.send (JR.get-field f_dropCellPositionHistory this) jm_isCellPositionWithDrop_1 _cellPosition)
            (begin
            (set! _layer (JR.send (JR.get-field f_dropCellPositionHistory this) jm_getLayerInterface_1 _cellPosition))
            (when (eq? _layer (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER))
                (begin
                (jreturn _emptyType)))
            (set! _rtsLayer _layer)
            (when (not (= (JR.send _rtsLayer jm_getType_0) (WaypointLayer.jm_getStaticType_0)))
                (begin
                (jreturn _emptyType)))))
        (jreturn _currentType))))
    (define/override (jm_getCustomMapArray_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_customMapArray this)))))))
(define (CustomMapGenerator.jclassValue) CustomMapGenerator%)
(JR.registerType "CustomMapGenerator" CustomMapGenerator%)

(JR.registerClass! CustomMapGenerator% CustomMapGeneratorBase% #f)

(define (CustomMapGenerator.jinit_1 this _raceTrackGeographicMap)
  (CustomMapGeneratorBase.jinit_0 this)
    
    
    
    (set-field! f_dropCellPositionHistory this (DropCellPositionHistory.jm_getInstance_0))
    (let ([_mapArray JR.null][_size2 JR.null])
      (let/ec jreturn
        (JR.set-field! f_raceTrackGeographicMap this _raceTrackGeographicMap)
        (JR.set-field! f_geographicMapCellTypeFactory this (JR.send (JR.get-field f_raceTrackGeographicMap this) jm_getGeographicMapCellTypeFactory_0))
        (set! _mapArray (JR.send (JR.send _raceTrackGeographicMap jm_getRaceTrackData_0) jm_getMapArray_0))
        (set! _size2 (JR.length (vector-ref _mapArray 0)))
        (JR.set-field! f_customMapArray this (JR.newTypedArray #\I 0 (JR.length _mapArray) _size2))
        (when (or (not (= (JR.length _mapArray) (JR.length (JR.get-field f_customMapArray this)))) (not (= (JR.length (vector-ref _mapArray 0)) (JR.length (vector-ref (JR.get-field f_customMapArray this) 0)))))
            (begin
            (raise (JR.newException "Exception" "Array Incorrect")))))))
(define (CustomMapGenerator.jnew_1 _raceTrackGeographicMap)
  (JR.clinitChain CustomMapGeneratorBase%)
  (define this (new CustomMapGenerator% [jclass "CustomMapGenerator"]))
  (CustomMapGenerator.jinit_1 this _raceTrackGeographicMap)
  this)



