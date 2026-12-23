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
;; package org.allbinary.game.layer.waypoint

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/layer/building/event/BuildingEventListenerInterface.rkt"
  "./WaypointBase.rkt")
(lazy-require ["../../../../../org/allbinary/game/media/graphics/geography/map/racetrack/PathFindingInfoFactory.rkt" (PathFindingInfoFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/ForcedLogUtil.rkt" (ForcedLogUtil.jm_log_2)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/util/event/EventStrings.rkt" (EventStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/graphics/geography/pathfinding/BasicGeographicMapExtractedPathsCacheFactory.rkt" (BasicGeographicMapExtractedPathsCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/graphics/geography/pathfinding/PathGenerator.rkt" (PathGenerator.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListUtil.rkt" (BasicArrayListUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./WaypointBase.rkt"))
(provide (all-from-out "../../../../../org/allbinary/game/layer/building/event/BuildingEventListenerInterface.rkt"))

(define Waypoint%
  (class WaypointBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.waypoint.Waypoint")
    (field [f_logUtil JR.null])
    (field [f_basicArrayListUtil JR.null])
    (field [f_ownerLayer JR.null])
    (field [f_endList JR.null])
    (field [f_paths JR.null])
    (define/override (jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
    (let ([_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null][_tiledLayer JR.null])
      (let/ec jreturn
        (super jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
        (set! _geographicMapCompositeInterface _allBinaryGameLayerManager)
        (set! _geographicMapInterface (vector-ref (JR.send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
        (set! _tiledLayer (JR.send _geographicMapInterface jm_getAllBinaryTiledLayer_0))
        (when (not (eq? (JR.get-field f_paths this) (JR.get-field f_NULL_ARRAY_OF_ARRAY (JR.get-field f_basicArrayListUtil this))))
            (begin
            (raise (JR.newException "RuntimeException"))))
        (JR.set-field! f_endList this (JR.send (JR.get-field f_ownerLayer this) jm_getEndGeographicMapCellPositionList_0))
        (JR.set-field! f_paths this (JR.newArray JR.null (JR.send _tiledLayer jm_getColumns_0) (JR.send _tiledLayer jm_getRows_0)))
        (JR.send this jm_clearPaths_0))))
    (define/public (jm_releaseCachedPaths_0)
    (let ([_pathsList JR.null][_rowIndex JR.null][_columnIndex JR.null])
      (let/ec jreturn
        (begin
            (set! _columnIndex (JR.length (JR.get-field f_paths this)))
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _columnIndex 1))]) (set! _columnIndex jvalue) jvalue) 0)
                (let/ec jcontinue
            (begin
                (set! _rowIndex (JR.length (JR.get-field f_paths this)))
                (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _rowIndex 1))]) (set! _rowIndex jvalue) jvalue) 0)
                    (let/ec jcontinue
                (set! _pathsList (vector-ref (vector-ref (JR.get-field f_paths this) _columnIndex) _rowIndex))
                (when (not (eq? _pathsList (JR.send (JR.get-field f_basicArrayListUtil this) jm_getImmutableInstance_0)))
                    (begin
                    (JR.send (BasicGeographicMapExtractedPathsCacheFactory.jm_getInstance_0) jm_release_1 _pathsList)))) (jloop)))))) (jloop))))))))
    (define/override (jm_getPathsListFromCacheOnly_1 _geographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (jreturn (vector-ref (vector-ref (JR.get-field f_paths this) (JR.send _geographicMapCellPosition jm_getColumn_0)) (JR.send _geographicMapCellPosition jm_getRow_0))))))
    (define/override (jm_getPathsListRunnable_1 _geographicMapCellPosition)
    (let ([_pathsList JR.null])
      (let/ec jreturn
        (set! _pathsList (vector-ref (vector-ref (JR.get-field f_paths this) (JR.send _geographicMapCellPosition jm_getColumn_0)) (JR.send _geographicMapCellPosition jm_getRow_0)))
        (when (eq? _pathsList (JR.send (JR.get-field f_basicArrayListUtil this) jm_getImmutableInstance_0))
            (begin
            (set! _pathsList (JR.send this jm_createPaths_1 _geographicMapCellPosition))
            (vector-set! (vector-ref (JR.get-field f_paths this) (JR.send _geographicMapCellPosition jm_getColumn_0)) (JR.send _geographicMapCellPosition jm_getRow_0) _pathsList)))
        (jreturn _pathsList))))
    (define/public (jm_getEndGeographicMapCellPosition_1 _startGeographicMapCellPosition)
    (let ([_endGeographicMapCellPosition JR.null][_index JR.null])
      (let/ec jreturn
        (set! _endGeographicMapCellPosition (JR.send (JR.get-field f_basicArrayListUtil this) jm_getRandom_1 (JR.get-field f_endList this)))
        (when (eq? _startGeographicMapCellPosition _endGeographicMapCellPosition)
            (begin
            (begin
                (set! _index (JR.i32 (- (JR.send (JR.get-field f_endList this) jm_size_0) 1)))
                (let/ec jbreak (let jloop () (when (>= _index 0)
                    (let/ec jcontinue
                (set! _endGeographicMapCellPosition (JR.send (JR.get-field f_endList this) jm_get_1 _index))
                (when (not (eq? _startGeographicMapCellPosition _endGeographicMapCellPosition))
                    (begin
                    (jbreak (void)))))
                    (set! _index (JR.i32 (- _index 1))) (jloop)))))))
        (jreturn _endGeographicMapCellPosition))))
    (define/public (jm_createPaths_1 _startGeographicMapCellPosition)
    (let ([_endGeographicMapCellPosition JR.null][_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null][_raceTrackGeographicMap JR.null][_raceTrackGeographicMapCellTypeFactory JR.null][_customMapGenerator JR.null][_customMapArray JR.null][_pathFindingInfo JR.null][_list JR.null])
      (let/ec jreturn
        (when (= (JR.send (JR.get-field f_endList this) jm_size_0) 0)
            (begin
            (jreturn (JR.send (JR.get-field f_basicArrayListUtil this) jm_getImmutableInstance_0))))
        (set! _endGeographicMapCellPosition (JR.send this jm_getEndGeographicMapCellPosition_1 _startGeographicMapCellPosition))
        (when (JR.null? _endGeographicMapCellPosition)
            (begin
            (jreturn (JR.send (JR.get-field f_basicArrayListUtil this) jm_getImmutableInstance_0))))
        (when (eq? _startGeographicMapCellPosition _endGeographicMapCellPosition)
            (begin
            (if (JR.send (JR.get-field f_ownerLayer this) jm_shouldHandleStartSameAsEnd_0)
                (begin
                (jreturn (JR.send (JR.get-field f_basicArrayListUtil this) jm_getImmutableInstance_0)))
                (begin
                (raise (JR.newException "Exception" (JR.concat "Start should not be End: " (JR.str (JR.send (JR.get-field f_endList this) jm_size_0)))))))))
        (set! _geographicMapCompositeInterface (JR.get-field f_allBinaryGameLayerManagerP this))
        (set! _geographicMapInterface (vector-ref (JR.send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
        (set! _raceTrackGeographicMap _geographicMapInterface)
        (set! _raceTrackGeographicMapCellTypeFactory (JR.send _raceTrackGeographicMap jm_getGeographicMapCellTypeFactory_0))
        (set! _customMapGenerator (JR.send _raceTrackGeographicMap jm_getCustomMapGenerator_0))
        (JR.send _customMapGenerator jm_copyMapIntoCustomMap_0)
        (set! _customMapArray (JR.send _customMapGenerator jm_getCustomMapArray_0))
        (vector-set! (vector-ref _customMapArray (JR.send _startGeographicMapCellPosition jm_getRow_0)) (JR.send _startGeographicMapCellPosition jm_getColumn_0) (JR.send _raceTrackGeographicMapCellTypeFactory jm_getStartType_0))
        (vector-set! (vector-ref _customMapArray (JR.send _endGeographicMapCellPosition jm_getRow_0)) (JR.send _endGeographicMapCellPosition jm_getColumn_0) (JR.send _raceTrackGeographicMapCellTypeFactory jm_getEndType_0))
        (set! _pathFindingInfo (JR.send (PathFindingInfoFactory.jm_getInstance_0) jm_getInstancePathFindingInfo_2 _raceTrackGeographicMap _customMapArray))
        (set! _list (JR.send (PathGenerator.jm_getInstance_0) jm_getInstanceNoCache_3 _geographicMapInterface _pathFindingInfo 2))
        (when (< (JR.send _list jm_size_0) 1)
            (begin
            (raise (JR.newException "Exception" "Path may have been cleared by clearing caching"))))
        (jreturn _list))))
    (define/override (jm_onEvent_1 _eventObject)
    (let ()
      (let/ec jreturn
        (ForcedLogUtil.jm_log_2 (JR.get-field f_PERFORMANCE_MESSAGE (EventStrings.jm_getInstance_0)) this))))
    (define/public (jm_onBuildingEvent_1 _event)
    (let ()
      (let/ec jreturn
        (JR.send this jm_clearPaths_0))))
    (define/public (jm_clearPaths_0)
    (let ([_rowIndex JR.null][_columnIndex JR.null])
      (let/ec jreturn
        (begin
            (set! _columnIndex (JR.length (JR.get-field f_paths this)))
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _columnIndex 1))]) (set! _columnIndex jvalue) jvalue) 0)
                (let/ec jcontinue
            (begin
                (set! _rowIndex (JR.length (JR.get-field f_paths this)))
                (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _rowIndex 1))]) (set! _rowIndex jvalue) jvalue) 0)
                    (let/ec jcontinue
                (vector-set! (vector-ref (JR.get-field f_paths this) _columnIndex) _rowIndex (JR.send (JR.get-field f_basicArrayListUtil this) jm_getImmutableInstance_0))) (jloop)))))) (jloop))))))))
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_getConnectedWaypointList_0) jm_clear_0)
        (JR.send this jm_releaseCachedPaths_0))))
    (define/override (jm_visit_1 _unitLayer)
    (let ([_size JR.null][_unitWaypointBehavior JR.null][_rtsLayer JR.null])
      (let/ec jreturn
        (when (not (eq? (vector-ref (JR.send _unitLayer jm_getGroupInterface_0) 0) (vector-ref (JR.send (JR.get-field f_ownerLayer this) jm_getGroupInterface_0) 0)))
            (begin
            (jreturn (void))))
        (set! _size (JR.send (JR.send this jm_getConnectedWaypointList_0) jm_size_0))
        (when (> _size 0)
            (begin
            (set! _unitWaypointBehavior (JR.send _unitLayer jm_getWaypointBehavior_0))
            (let/ec jbreak (let jloop () (when (> (JR.send (JR.send this jm_getConnectedWaypointList_0) jm_size_0) 0)
                    (let/ec jcontinue
                (set! _rtsLayer (JR.send (JR.send this jm_getConnectedWaypointList_0) jm_get_1 0))
                (if (JR.send _rtsLayer jm_isDestroyed_0)
                    (begin
                    (JR.send (JR.send this jm_getConnectedWaypointList_0) jm_remove_1 _rtsLayer))
                    (begin
                    (JR.send _unitLayer jm_handleCost_1 (JR.get-field f_ownerLayer this))
                    (JR.send _unitWaypointBehavior jm_insertWaypoint_2 0 _rtsLayer)
                    (jbreak (void))))) (jloop)))))))))))
(define (Waypoint.jclassValue) Waypoint%)
(JR.registerType "Waypoint" Waypoint%)

(JR.registerClass! Waypoint% WaypointBase% #f)

(define (Waypoint.jinit_2 this _ownerLayer _sound)
  (WaypointBase.jinit_1 this _sound)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_basicArrayListUtil this (BasicArrayListUtil.jm_getInstance_0))
    
    (set-field! f_endList this (JR.send (JR.get-field f_basicArrayListUtil this) jm_getImmutableInstance_0))
    (set-field! f_paths this (JR.get-field f_NULL_ARRAY_OF_ARRAY (JR.get-field f_basicArrayListUtil this)))
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_ownerLayer this _ownerLayer))))
(define (Waypoint.jnew_2 _ownerLayer _sound)
  (JR.clinitChain WaypointBase%)
  (define this (new Waypoint% [jclass "Waypoint"]))
  (Waypoint.jinit_2 this _ownerLayer _sound)
  this)



