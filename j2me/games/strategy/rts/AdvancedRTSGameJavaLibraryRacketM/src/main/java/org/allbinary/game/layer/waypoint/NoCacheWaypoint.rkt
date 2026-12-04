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
(lazy-require ["../../../../../org/allbinary/logic/util/event/EventStrings.rkt" (EventStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/graphics/geography/pathfinding/PathGenerator.rkt" (PathGenerator.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListUtil.rkt" (BasicArrayListUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./WaypointBase.rkt"))
(provide (all-from-out "../../../../../org/allbinary/game/layer/building/event/BuildingEventListenerInterface.rkt"))

(define NoCacheWaypoint%
  (class WaypointBase%
    (super-new)
    (field [f_ownerLayer JR.null])
    (define/override (jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
    (let ()
      (let/ec jreturn
        (super jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager))))
    (define/public (jm_releaseCachedPaths_0)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_getPathsListFromCacheOnly_1 _geographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (jreturn (send (BasicArrayListUtil.jm_getInstance_0) jm_getImmutableInstance_0)))))
    (define/override (jm_getPathsListRunnable_1 _geographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (jreturn (send this jm_createPaths_1 _geographicMapCellPosition)))))
    (define/public (jm_getEndGeographicMapCellPosition_1 _startGeographicMapCellPosition)
    (let ([_endList JR.null][_endGeographicMapCellPosition JR.null][_index JR.null])
      (let/ec jreturn
        (set! _endList (send (get-field f_ownerLayer this) jm_getEndGeographicMapCellPositionList_0))
        (set! _endGeographicMapCellPosition (send (BasicArrayListUtil.jm_getInstance_0) jm_getRandom_1 _endList))
        (when (eq? _startGeographicMapCellPosition _endGeographicMapCellPosition)
            (begin
            (begin
                (set! _index (JR.i32 (- (send _endList jm_size_0) 1)))
                (let/ec jbreak (let jloop () (when (>= _index 0)
                    (let/ec jcontinue
                (set! _endGeographicMapCellPosition (send _endList jm_get_1 _index))
                (when (not (eq? _startGeographicMapCellPosition _endGeographicMapCellPosition))
                    (begin
                    (jbreak (void)))))
                    (set! _index (JR.i32 (- _index 1))) (jloop)))))))
        (jreturn _endGeographicMapCellPosition))))
    (define/public (jm_createPaths_1 _startGeographicMapCellPosition)
    (let ([_endGeographicMapCellPosition JR.null][_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null][_raceTrackGeographicMap JR.null][_raceTrackGeographicMapCellTypeFactory JR.null][_customMapGenerator JR.null][_customMapArray JR.null][_pathFindingInfo JR.null][_list JR.null])
      (let/ec jreturn
        (set! _endGeographicMapCellPosition (send this jm_getEndGeographicMapCellPosition_1 _startGeographicMapCellPosition))
        (when (JR.null? _endGeographicMapCellPosition)
            (begin
            (jreturn (send (BasicArrayListUtil.jm_getInstance_0) jm_getImmutableInstance_0))))
        (when (eq? _startGeographicMapCellPosition _endGeographicMapCellPosition)
            (begin
            (if (send (get-field f_ownerLayer this) jm_shouldHandleStartSameAsEnd_0)
                (begin
                (jreturn (send (BasicArrayListUtil.jm_getInstance_0) jm_getImmutableInstance_0)))
                (begin
                (raise (JR.newException "Exception" (JR.concat "Start should not be End: " (JR.str _endGeographicMapCellPosition))))))))
        (set! _geographicMapCompositeInterface (get-field f_allBinaryGameLayerManagerP this))
        (set! _geographicMapInterface (vector-ref (send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
        (set! _raceTrackGeographicMap _geographicMapInterface)
        (set! _raceTrackGeographicMapCellTypeFactory (send _raceTrackGeographicMap jm_getGeographicMapCellTypeFactory_0))
        (set! _customMapGenerator (send _raceTrackGeographicMap jm_getCustomMapGenerator_0))
        (send _customMapGenerator jm_copyMapIntoCustomMap_0)
        (set! _customMapArray (send _customMapGenerator jm_getCustomMapArray_0))
        (vector-set! (vector-ref _customMapArray (send _startGeographicMapCellPosition jm_getRow_0)) (send _startGeographicMapCellPosition jm_getColumn_0) (send _raceTrackGeographicMapCellTypeFactory jm_getStartType_0))
        (vector-set! (vector-ref _customMapArray (send _endGeographicMapCellPosition jm_getRow_0)) (send _endGeographicMapCellPosition jm_getColumn_0) (send _raceTrackGeographicMapCellTypeFactory jm_getEndType_0))
        (set! _pathFindingInfo (send (PathFindingInfoFactory.jm_getInstance_0) jm_getInstancePathFindingInfo_2 _raceTrackGeographicMap _customMapArray))
        (set! _list (send (PathGenerator.jm_getInstance_0) jm_getInstanceNoCache_3 _geographicMapInterface _pathFindingInfo 2))
        (when (< (send _list jm_size_0) 1)
            (begin
            (raise (JR.newException "Exception" "Path may have been cleared by clearing caching"))))
        (jreturn _list))))
    (define/override (jm_onEvent_1 _eventObject)
    (let ()
      (let/ec jreturn
        (ForcedLogUtil.jm_log_2 (get-field f_PERFORMANCE_MESSAGE (EventStrings.jm_getInstance_0)) this))))
    (define/public (jm_onBuildingEvent_1 _event)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
        (JR.className (send this jm_getConnectedWaypointList_0)))))
    (define/override (jm_visit_1 _unitLayer)
    (let ([_size JR.null][_unitWaypointBehavior JR.null][_rtsLayer JR.null])
      (let/ec jreturn
        (when (not (eq? (vector-ref (send _unitLayer jm_getGroupInterface_0) 0) (vector-ref (send (get-field f_ownerLayer this) jm_getGroupInterface_0) 0)))
            (begin
            (jreturn (void))))
        (set! _size (JR.className (send this jm_getConnectedWaypointList_0)))
        (when (> _size 0)
            (begin
            (set! _unitWaypointBehavior (send _unitLayer jm_getWaypointBehavior_0))
            (let/ec jbreak (let jloop () (when (> (JR.className (send this jm_getConnectedWaypointList_0)) 0)
                    (let/ec jcontinue
                (set! _rtsLayer (JR.className (send this jm_getConnectedWaypointList_0)))
                (if (send _rtsLayer jm_isDestroyed_0)
                    (begin
                    (JR.className (send this jm_getConnectedWaypointList_0)))
                    (begin
                    (send _unitLayer jm_handleCost_1 (get-field f_ownerLayer this))
                    (send _unitWaypointBehavior jm_insertWaypoint_2 0 _rtsLayer)
                    (jbreak (void))))) (jloop)))))))))))
(define (NoCacheWaypoint.jclassValue) NoCacheWaypoint%)

(JR.registerClass! NoCacheWaypoint% WaypointBase% #f)

(define (NoCacheWaypoint.jinit_2 this _ownerLayer _sound)
  (WaypointBase.jinit_1 this _sound)
    
    (let ()
      (let/ec jreturn
        (void)
        (set-field! f_ownerLayer this _ownerLayer))))
(define (NoCacheWaypoint.jnew_2 _ownerLayer _sound)
  (JR.clinitChain WaypointBase%)
  (define this (new NoCacheWaypoint% [jclass "NoCacheWaypoint"]))
  (NoCacheWaypoint.jinit_2 this _ownerLayer _sound)
  this)



