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
;; package org.allbinary.media.graphics.geography.map.racetrack.drop

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "./RaceTrackDropCellPositionGenerator.rkt")
(lazy-require ["../../../../../../../../org/allbinary/game/identification/GroupCommonFactory.rkt" (GroupCommonFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/direction/DirectionFactory.rkt" (DirectionFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/game/identification/BasicGroupFactory.rkt" (BasicGroupFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/game/layer/AllBinaryGameLayerManager.rkt" (AllBinaryGameLayerManager.jstatic_ID)])
(lazy-require ["../../../../../../../../org/allbinary/game/layer/geographic/map/LayerCoveringCellPositionsUtil.rkt" (LayerCoveringCellPositionsUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapDirectionUtil.rkt" (GeographicMapDirectionUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.rkt" (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)])
(lazy-require ["../../../../../../../../org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory.rkt" (DropCellPositionHistory.jm_getInstance_0)])
(lazy-require ["./RaceTrackAdjacentDropLayerFactory.rkt" (RaceTrackAdjacentDropLayerFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./RaceTrackDropCellPositionGenerator.rkt"))

(define RaceTrackAdjacentDropCellPositionGenerator%
  (class RaceTrackDropCellPositionGenerator%
    (super-new)
    (field [f_layerCoveringCellPositionsUtil JR.null])
    (field [f_groupCommonFactory JR.null])
    (field [f_surroundingCellPositions JR.null])
    (field [f_hashtable JR.null])
    (field [f_geographicMapDirectionUtil JR.null])
    (define/public (jm_getFirstNonRoadAdjacentCellPosition_2 _column _row)
    (let ([_nonRoadGeographicMapCellPosition JR.null][_geographicMapCellPositionFactory JR.null][_baseRaceTrackGeographicMap JR.null][_raceTrackGeographicMapCellTypeFactory JR.null][_geographicMapCellPosition JR.null][_raceTrackGeographicMapCellType JR.null][_index JR.null])
      (let/ec jreturn
        (set! _nonRoadGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (set! _geographicMapCellPositionFactory (JR.className (get-field f_raceTrackGeographicMap this)))
        (vector-set! (get-field f_surroundingCellPositions this) 0 (send _geographicMapCellPositionFactory jm_getAt_2 _column (JR.i32 (- _row 1))))
        (vector-set! (get-field f_surroundingCellPositions this) 1 (send _geographicMapCellPositionFactory jm_getAt_2 _column (JR.i32 (+ _row 1))))
        (vector-set! (get-field f_surroundingCellPositions this) 2 (send _geographicMapCellPositionFactory jm_getAt_2 (JR.i32 (- _column 1)) _row))
        (vector-set! (get-field f_surroundingCellPositions this) 3 (send _geographicMapCellPositionFactory jm_getAt_2 (JR.i32 (+ _column 1)) _row))
        (set! _baseRaceTrackGeographicMap (get-field f_raceTrackGeographicMap this))
        (set! _raceTrackGeographicMapCellTypeFactory (send _baseRaceTrackGeographicMap jm_getGeographicMapCellTypeFactory_0))
        (set! _geographicMapCellPosition JR.null)
        (set! _raceTrackGeographicMapCellType JR.null)
        (begin
            (set! _index (JR.length (get-field f_surroundingCellPositions this)))
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (set! _geographicMapCellPosition (vector-ref (get-field f_surroundingCellPositions this) _index))
            (set! _raceTrackGeographicMapCellType (JR.className (get-field f_raceTrackGeographicMap this)))
            (when (not (send _raceTrackGeographicMapCellTypeFactory jm_isPath_1 _raceTrackGeographicMapCellType))
                (begin
                (set! _nonRoadGeographicMapCellPosition _geographicMapCellPosition)
                (jbreak (void))))) (jloop)))))
        (jreturn _nonRoadGeographicMapCellPosition))))
    (define/override (jm_update_2 _allBinaryGameLayerManager _geographicMapInterface)
    (let ()
      (let/ec jreturn
        (send (get-field f_hashtable this) jm_put_2 (AllBinaryGameLayerManager.jstatic_ID) _allBinaryGameLayerManager)
        (super jm_update_2 _allBinaryGameLayerManager _geographicMapInterface))))
    (define/override (jm_drop_2 _allBinaryLayerManager _index)
    (let ([_geographicMapCellPosition JR.null][_randomGeographicMapCellPosition JR.null][_dropCellPositionHistory JR.null][_direction JR.null][_objectCanBeNull JR.null][_point JR.null][_x JR.null][_y JR.null][_z JR.null][_layerInterface JR.null][_baseRaceTrackGeographicMap JR.null][_list JR.null][_geographicMapCellType JR.null][_index2 JR.null])
      (let/ec jreturn
        (set! _geographicMapCellPosition (JR.className (get-field f_list this)))
        (set! _randomGeographicMapCellPosition (send this jm_getFirstNonRoadAdjacentCellPosition_2 (send _geographicMapCellPosition jm_getColumn_0) (send _geographicMapCellPosition jm_getRow_0)))
        (when (JR.null? _randomGeographicMapCellPosition)
            (begin
            (jreturn (void))))
        (set! _dropCellPositionHistory (DropCellPositionHistory.jm_getInstance_0))
        (when (not (send _dropCellPositionHistory jm_isCellPositionWithDrop_1 _geographicMapCellPosition))
            (begin
            (set! _direction (send (get-field f_geographicMapDirectionUtil this) jm_getDirectionFromCellPositionToAdjacentCellPosition_2 _randomGeographicMapCellPosition _geographicMapCellPosition))
            (set! _objectCanBeNull (send (get-field f_hashtable this) jm_get_1 (get-field f_ID (get-field f_groupCommonFactory this))))
            (if (not (JR.null? _objectCanBeNull))
                (begin
                (void))
                (begin
                (send (get-field f_hashtable this) jm_put_2 (get-field f_ID (get-field f_groupCommonFactory this)) (get-field f_NONE_ARRAY (BasicGroupFactory.jm_getInstance_0)))))
            (send (get-field f_hashtable this) jm_put_2 (get-field f_NAME (DirectionFactory.jm_getInstance_0)) _direction)
            (set! _point (send _randomGeographicMapCellPosition jm_getPoint_0))
            (set! _x (send _point jm_getX_0))
            (set! _y (send _point jm_getY_0))
            (set! _z (send _point jm_getZ_0))
            (set! _layerInterface (JR.className (send (RaceTrackAdjacentDropLayerFactory.jm_getInstance_0) jm_getRandomInstance_0)))
            (set! _baseRaceTrackGeographicMap (get-field f_raceTrackGeographicMap this))
            (set! _list (send (get-field f_layerCoveringCellPositionsUtil this) jm_getAll_4 _baseRaceTrackGeographicMap _randomGeographicMapCellPosition _layerInterface (BasicArrayListD.jnew_0)))
            (when (send _dropCellPositionHistory jm_anyCellPositionWithDrop_1 _list)
                (begin
                (jreturn (void))))
            (set! _geographicMapCellType JR.null)
            (begin
                (set! _index2 (send _list jm_size_0))
                (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index2 1))]) (set! _index2 jvalue) jvalue) 0)
                    (let/ec jcontinue
                (set! _geographicMapCellType (JR.className (get-field f_raceTrackGeographicMap this)))
                (when (JR.className (get-field f_raceTrackGeographicMapCellTypeFactory this))
                    (begin
                    (jreturn (void))))) (jloop)))))
            (send _dropCellPositionHistory jm_addAll_2 _list _layerInterface)
            (send _allBinaryLayerManager jm_append_1 _layerInterface))))))))
(define (RaceTrackAdjacentDropCellPositionGenerator.jclassValue) RaceTrackAdjacentDropCellPositionGenerator%)

(JR.registerClass! RaceTrackAdjacentDropCellPositionGenerator% RaceTrackDropCellPositionGenerator% #f)

(define RaceTrackAdjacentDropCellPositionGenerator.jcell_SINGLETON 'jnone)
(define (RaceTrackAdjacentDropCellPositionGenerator.jstatic_SINGLETON)
  (JR.clinitChain RaceTrackDropCellPositionGenerator%)
  (when (eq? RaceTrackAdjacentDropCellPositionGenerator.jcell_SINGLETON 'jnone) (set! RaceTrackAdjacentDropCellPositionGenerator.jcell_SINGLETON (RaceTrackAdjacentDropCellPositionGenerator.jnew_0)))
  RaceTrackAdjacentDropCellPositionGenerator.jcell_SINGLETON)
(define (RaceTrackAdjacentDropCellPositionGenerator.jsetstatic_SINGLETON value)
  (JR.clinitChain RaceTrackDropCellPositionGenerator%) (set! RaceTrackAdjacentDropCellPositionGenerator.jcell_SINGLETON value))

(define (RaceTrackAdjacentDropCellPositionGenerator.jinit_0 this)
  (RaceTrackDropCellPositionGenerator.jinit_0 this)
    (set-field! f_layerCoveringCellPositionsUtil this (LayerCoveringCellPositionsUtil.jm_getInstance_0))
    (set-field! f_groupCommonFactory this (GroupCommonFactory.jm_getInstance_0))
    (set-field! f_surroundingCellPositions this (JR.newArray JR.null 4))
    (set-field! f_hashtable this (send (StdUtil.jm_getInstance_0) jm_createHashtable_0))
    (set-field! f_geographicMapDirectionUtil this (GeographicMapDirectionUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (RaceTrackAdjacentDropCellPositionGenerator.jnew_0)
  (JR.clinitChain RaceTrackDropCellPositionGenerator%)
  (define this (new RaceTrackAdjacentDropCellPositionGenerator% [jclass "RaceTrackAdjacentDropCellPositionGenerator"]))
  (RaceTrackAdjacentDropCellPositionGenerator.jinit_0 this)
  this)

(define (RaceTrackAdjacentDropCellPositionGenerator.jm_getInstance_0)
  (JR.clinitChain RaceTrackDropCellPositionGenerator%)
    (let ()
      (let/ec jreturn
        (jreturn (RaceTrackAdjacentDropCellPositionGenerator.jstatic_SINGLETON)))))



