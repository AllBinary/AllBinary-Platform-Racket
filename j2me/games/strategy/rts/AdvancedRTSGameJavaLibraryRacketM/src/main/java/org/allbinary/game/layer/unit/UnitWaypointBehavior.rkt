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
;; package org.allbinary.game.layer.unit

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/layer/WaypointBehaviorBase.rkt"
  "../../../../../org/allbinary/game/layer/waypoint/event/WaypointEventListenerInterface.rkt"
  "../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../org/allbinary/game/input/form/PrimaryWaypointHelper.rkt" (PrimaryWaypointHelper.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/SensorActionFactory.rkt" (SensorActionFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.rkt" (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/ForcedLogUtil.rkt" (ForcedLogUtil.jm_log_2)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/util/event/EventStrings.rkt" (EventStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.rkt" (GeographicMapCellHistory.jnew_0)])
(lazy-require ["../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.rkt" (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)])
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListUtil.rkt" (BasicArrayListUtil.jm_getInstance_0)])
(lazy-require ["./UnitWaypointStrings.rkt" (UnitWaypointStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/layer/WaypointBehaviorBase.rkt"))
(provide (all-from-out "../../../../../org/allbinary/game/layer/waypoint/event/WaypointEventListenerInterface.rkt"))

(define UnitWaypointBehavior%
  (class WaypointBehaviorBase%
    (super-new)
    (field [f_commonSeps JR.null])
    (field [f_unitWaypointStrings JR.null])
    (field [f_longWeaponRange 0])
    (field [f_sensorAction JR.null])
    (field [f_completeTimeDelayHelper JR.null])
    (field [f_currentGeographicMapCellHistoryP JR.null])
    (field [f_lastPathGeographicMapCellPosition JR.null])
    (field [f_currentPathGeographicMapCellPosition JR.null])
    (field [f_FAKE_WAYPOINT_LAYER JR.null])
    (field [f_targetList JR.null])
    (field [f_possibleTargetList JR.null])
    (field [f_associatedAdvancedRTSGameLayer JR.null])
    (field [f_moving #f])
    (field [f_movingFromStopped #f])
    (field [f_waypointPathsListP JR.null])
    (field [f_currentTargetDistance 0])
    (field [f_currentTargetLayerInterfaceP JR.null])
    (field [f_trackingWaypoint #f])
    (field [f_repeatedToLong JR.null])
    (define/public (jm_initRange_1 _weaponRange)
    (let ()
      (let/ec jreturn
        (set-field! f_longWeaponRange this (JR.idiv _weaponRange 2)))))
    (define/public (jm_onEvent_1 _eventObject)
    (let ()
      (let/ec jreturn
        (ForcedLogUtil.jm_log_2 (get-field f_PERFORMANCE_MESSAGE (EventStrings.jm_getInstance_0)) this))))
    (define/public (jm_onWaypointEvent_1 _event)
    (let ([_advancedRTSGameLayer JR.null])
      (let/ec jreturn
        (set! _advancedRTSGameLayer (send _event jm_getRtsLayer_0))
        (JR.className (get-field f_waypointLogHelperP (get-field f_associatedAdvancedRTSGameLayer this)))
        (if (send (get-field f_associatedAdvancedRTSGameLayer this) jm_isSelected_0)
            (begin
            (send this jm_addWaypointFromUser_1 _advancedRTSGameLayer))
            (when (send _advancedRTSGameLayer jm_shouldAddWaypointFromBuilding_0)
            (begin
            (send this jm_addWaypointFromBuilding_1 _advancedRTSGameLayer)))))))
    (define/public (jm_addWaypointFromUser_1 _advancedRTSGameLayer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_addWaypointFromBuilding_1 _advancedRTSGameLayer)
    (let ()
      (let/ec jreturn
        (when (or (eq? _advancedRTSGameLayer (send (PrimaryWaypointHelper.jm_getInstance_0) jm_getWaypointLayer_0)) (eq? (send _advancedRTSGameLayer jm_getParentLayer_0) (send (get-field f_associatedAdvancedRTSGameLayer this) jm_getParentLayer_0)))
            (begin
            (when (not (send (get-field f_targetList this) jm_contains_1 _advancedRTSGameLayer))
                (begin
                (JR.className (get-field f_waypointLogHelperP (get-field f_associatedAdvancedRTSGameLayer this)))
                (when (send _advancedRTSGameLayer jm_isDestroyed_0)
                    (begin
                    (raise (JR.newException "Exception" (JR.concat "Trying to add a dead: " (JR.str _advancedRTSGameLayer))))))
                (send (get-field f_targetList this) jm_add_1 _advancedRTSGameLayer)
                (JR.className (get-field f_waypointLogHelperP (get-field f_associatedAdvancedRTSGameLayer this))))))))))
    (define/override (jm_isWaypointListEmptyOrOnlyTargets_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_insertWaypoint_2 _index _rtsLayer)
    (let ()
      (let/ec jreturn
        (when (send this jm_canInsertWaypoint_2 _index _rtsLayer)
            (begin
            (JR.className (get-field f_waypointLogHelperP (get-field f_associatedAdvancedRTSGameLayer this)))
            (when (send _rtsLayer jm_isDestroyed_0)
                (begin
                (raise (JR.newException "Exception" (JR.concat "Trying to add a dead: " (JR.str _rtsLayer))))))
            (send (get-field f_targetList this) jm_addAt_2 _index _rtsLayer)
            (JR.className (get-field f_waypointLogHelperP (get-field f_associatedAdvancedRTSGameLayer this)))
            (jreturn #t)))
        (jreturn #f))))
    (define/public (jm_move_0)
    (let ()
      (let/ec jreturn
        (if (send this jm_isMoving_0)
            (begin
            (send this jm_setMovingFromStopped_1 #f))
            (begin
            (send this jm_setMovingFromStopped_1 #t)))
        (send this jm_setMoving_1 #f))))
    (define/public (jm_setRandomGeographicMapCellHistory_1 _pathsList)
    (let ([_size JR.null][_geographicMapCellPositionBasicArrayList JR.null])
      (let/ec jreturn
        (set! _size (send _pathsList jm_size_0))
        (JR.className (get-field f_waypointLogHelperP (get-field f_associatedAdvancedRTSGameLayer this)))
        (when (> _size 0)
            (begin
            (set! _geographicMapCellPositionBasicArrayList (send (BasicArrayListUtil.jm_getInstance_0) jm_getRandom_1 _pathsList))
            (send this jm_setGeographicMapCellHistoryPath_1 _geographicMapCellPositionBasicArrayList))))))
    (define/public (jm_setGeographicMapCellHistoryPath_1 _geographicMapCellPositionBasicArrayList)
    (let ()
      (let/ec jreturn
        (set-field! f_lastPathGeographicMapCellPosition this (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (when (get-field f_showMoreCaptionStates (get-field f_associatedAdvancedRTSGameLayer this))
            (begin
            (JR.className (send (get-field f_associatedAdvancedRTSGameLayer this) jm_getCaptionAnimationHelper_0))))
        (send (get-field f_currentGeographicMapCellHistoryP this) jm_init_0)
        (send (get-field f_associatedAdvancedRTSGameLayer this) jm_init_2 (get-field f_currentGeographicMapCellHistoryP this) _geographicMapCellPositionBasicArrayList)
        (send this jm_setTrackingWaypoint_1 #t)
        (send (send this jm_getCompleteTimeDelayHelper_0) jm_setStartTimeTNT_0))))
    (define/public (jm_canInsertWaypoint_2 _index _rtsLayer)
    (let ()
      (let/ec jreturn
        (if (> (send (get-field f_targetList this) jm_size_0) 4)
            (begin
            (void))
            (if (send (get-field f_targetList this) jm_contains_1 _rtsLayer)
            (begin
            (void))
            (begin
            (jreturn #t))))
        (jreturn #f))))
    (define/public (jm_addBuildingChase_2 _allbinaryLayer _cellPosition)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_moveAwayFromBuilding_1 _buildingLayer)
    (let ([_geographicMapCellPosition JR.null][_list JR.null][_pathsList JR.null])
      (let/ec jreturn
        (set! _geographicMapCellPosition (send (get-field f_associatedAdvancedRTSGameLayer this) jm_getCurrentGeographicMapCellPosition_0))
        (set! _list (JR.className (get-field f_geographicMapCellPositionAreaBase _buildingLayer)))
        (when (send _list jm_contains_1 _geographicMapCellPosition)
            (begin
            (when (send this jm_insertWaypoint_2 0 (get-field f_FAKE_WAYPOINT_LAYER this))
                (begin
                (JR.className (get-field f_waypointLogHelperP (get-field f_associatedAdvancedRTSGameLayer this)))
                (send this jm_setCurrentTargetLayerInterface_1 (get-field f_FAKE_WAYPOINT_LAYER this))
                (set! _pathsList (send _buildingLayer jm_getMoveOutOfBuildAreaPath_1 _geographicMapCellPosition))
                (send (get-field f_associatedAdvancedRTSGameLayer this) jm_setClosestGeographicMapCellHistory_1 _pathsList))))))))
    (define/override (jm_needToMove_0)
    (let ([_message JR.null])
      (let/ec jreturn
        (JR.className (get-field f_waypointLogHelperP (get-field f_associatedAdvancedRTSGameLayer this)))
        (when (or (or (send this jm_isTrackingWaypoint_0) (eq? (get-field f_sensorAction this) (get-field f_EVADE (SensorActionFactory.jm_getInstance_0)))) (and (not (eq? (get-field f_currentTargetLayerInterfaceP this) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))) (>= (send this jm_getCurrentTargetDistance_0) (JR.i32 (+ (get-field f_longWeaponRange this) (send (get-field f_currentTargetLayerInterfaceP this) jm_getHalfHeight_0))))))
            (begin
            (send (get-field f_repeatedToLong this) jm_setStartTimeTNT_0)
            (jreturn #t)))
        (when (send (get-field f_repeatedToLong this) jm_isTimeTNT_0)
            (begin
            (set! _message (JR.concat "Repeating too long: " (JR.str (send this jm_getMovementLogicAsString_0))))
            (ForcedLogUtil.jm_log_2 _message (get-field f_associatedAdvancedRTSGameLayer this))))
        (jreturn #f))))
    (define/override (jm_getMovementLogicAsString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (send _stringBuffer jm_append_1 "isTrackingWaypoint: ")
        (send _stringBuffer jm_appendboolean_1 (send this jm_isTrackingWaypoint_0))
        (send _stringBuffer jm_append_1 " sensorAction: ")
        (send _stringBuffer jm_append_1 (get-field f_name (get-field f_sensorAction this)))
        (send _stringBuffer jm_append_1 " getCurrentTargetLayerInterface: ")
        (send _stringBuffer jm_append_1 (send (StringUtil.jm_getInstance_0) jm_toString_1 (get-field f_currentTargetLayerInterfaceP this)))
        (when (not (eq? (get-field f_currentTargetLayerInterfaceP this) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (begin
            (send _stringBuffer jm_append_1 " Target Range: ")
            (send _stringBuffer jm_appendint_1 (send this jm_getCurrentTargetDistance_0))
            (send _stringBuffer jm_append_1 " >= ")
            (send _stringBuffer jm_appendint_1 (JR.i32 (+ (get-field f_longWeaponRange this) (send (get-field f_currentTargetLayerInterfaceP this) jm_getHalfHeight_0))))))
        (jreturn (send _stringBuffer jm_toString_0)))))
    (define/public (jm_isMovingFromStopped_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_movingFromStopped this)))))
    (define/public (jm_setMovingFromStopped_1 _movingFromStopped)
    (let ()
      (let/ec jreturn
        (set-field! f_movingFromStopped this _movingFromStopped))))
    (define/override (jm_setWaypointPathsList_1 _waypointPathsList)
    (let ()
      (let/ec jreturn
        (set-field! f_waypointPathsListP this _waypointPathsList))))
    (define/override (jm_getWaypointPathsList_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_waypointPathsListP this)))))
    (define/public (jm_isMoving_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_moving this)))))
    (define/public (jm_setMoving_1 _moving)
    (let ()
      (let/ec jreturn
        (set-field! f_moving this _moving))))
    (define/override (jm_isTrackingWaypoint_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_trackingWaypoint this)))))
    (define/public (jm_getPossibleTargetList_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_possibleTargetList this)))))
    (define/public (jm_setLastPathGeographicMapCellPosition_1 _lastPathGeographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (set-field! f_lastPathGeographicMapCellPosition this _lastPathGeographicMapCellPosition))))
    (define/public (jm_getLastPathGeographicMapCellPosition_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_lastPathGeographicMapCellPosition this)))))
    (define/public (jm_setCurrentPathGeographicMapCellPosition_1 _currentPathGeographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (set-field! f_currentPathGeographicMapCellPosition this _currentPathGeographicMapCellPosition))))
    (define/override (jm_getCurrentPathGeographicMapCellPosition_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_currentPathGeographicMapCellPosition this)))))
    (define/public (jm_setSensorAction_1 _sensorAction)
    (let ()
      (let/ec jreturn
        (set-field! f_sensorAction this _sensorAction))))
    (define/public (jm_getSensorAction_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_sensorAction this)))))
    (define/public (jm_setCurrentTargetLayerInterface_1 _currentTargetLayerInterface)
    (let ()
      (let/ec jreturn
        (set-field! f_currentTargetLayerInterfaceP this _currentTargetLayerInterface))))
    (define/override (jm_getCurrentTargetLayerInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_currentTargetLayerInterfaceP this)))))
    (define/public (jm_setCurrentTargetDistance_1 _currentTargetDistance)
    (let ()
      (let/ec jreturn
        (set-field! f_currentTargetDistance this _currentTargetDistance))))
    (define/public (jm_getCurrentTargetDistance_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_currentTargetDistance this)))))
    (define/public (jm_getCompleteTimeDelayHelper_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_completeTimeDelayHelper this)))))
    (define/override (jm_getCurrentGeographicMapCellHistory_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_currentGeographicMapCellHistoryP this)))))
    (define/public (jm_setTrackingWaypoint_1 _trackingWaypoint)
    (let ()
      (let/ec jreturn
        (set-field! f_trackingWaypoint this _trackingWaypoint))))))
(define (UnitWaypointBehavior.jclassValue) UnitWaypointBehavior%)

(JR.registerClass! UnitWaypointBehavior% WaypointBehaviorBase% #f)

(define (UnitWaypointBehavior.jinit_2 this _associatedAdvancedRTSGameLayer _fakeWaypoint)
  (WaypointBehaviorBase.jinit_0 this)
    (set-field! f_commonSeps this (CommonSeps.jm_getInstance_0))
    (set-field! f_unitWaypointStrings this (UnitWaypointStrings.jm_getInstance_0))
    (set-field! f_longWeaponRange this 0)
    (set-field! f_sensorAction this (get-field f_ATTACK (SensorActionFactory.jm_getInstance_0)))
    
    
    (set-field! f_lastPathGeographicMapCellPosition this (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (set-field! f_currentPathGeographicMapCellPosition this (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    
    
    
    
    (set-field! f_moving this #f)
    (set-field! f_movingFromStopped this #f)
    (set-field! f_waypointPathsListP this (send (BasicArrayListUtil.jm_getInstance_0) jm_getImmutableInstance_0))
    (set-field! f_currentTargetDistance this (Integer.jstatic_MAX_VALUE))
    (set-field! f_currentTargetLayerInterfaceP this (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
    
    (set-field! f_repeatedToLong this (TimeDelayHelper.jnew_1 22000))
    (let ()
      (let/ec jreturn
        (set-field! f_associatedAdvancedRTSGameLayer this _associatedAdvancedRTSGameLayer)
        (set-field! f_completeTimeDelayHelper this (TimeDelayHelper.jnew_1 30000))
        (set-field! f_targetList this (BasicArrayListD.jnew_0))
        (set-field! f_possibleTargetList this (BasicArrayListD.jnew_0))
        (send this jm_setWaypointPathsList_1 (send (BasicArrayListUtil.jm_getInstance_0) jm_getImmutableInstance_0))
        (set-field! f_currentGeographicMapCellHistoryP this (GeographicMapCellHistory.jnew_0))
        (set-field! f_FAKE_WAYPOINT_LAYER this _fakeWaypoint))))
(define (UnitWaypointBehavior.jnew_2 _associatedAdvancedRTSGameLayer _fakeWaypoint)
  (JR.clinitChain WaypointBehaviorBase%)
  (define this (new UnitWaypointBehavior% [jclass "UnitWaypointBehavior"]))
  (UnitWaypointBehavior.jinit_2 this _associatedAdvancedRTSGameLayer _fakeWaypoint)
  this)



