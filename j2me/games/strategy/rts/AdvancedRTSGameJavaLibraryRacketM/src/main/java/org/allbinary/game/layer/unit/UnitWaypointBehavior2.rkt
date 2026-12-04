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
  "../../../../../org/allbinary/game/layer/SteeringVisitor.rkt"
  "../../../../../java/lang/Integer.rkt"
  "./UnitWaypointBehavior.rkt")
(lazy-require ["../../../../../org/allbinary/J2MEUtil.rkt" (J2MEUtil.jm_isHTML_0)])
(lazy-require ["../../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/MultipassWaypointPathRunnable.rkt" (MultipassWaypointPathRunnable.jnew_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/WaypointPathRunnable.rkt" (WaypointPathRunnable.jnew_0)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.rkt" (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/tracking/TrackingEventHandler.rkt" (TrackingEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/java/bool/BooleanFactory.rkt" (BooleanFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/math/LayerDistanceUtil.rkt" (LayerDistanceUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.rkt" (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)])
(lazy-require ["../../../../../org/allbinary/thread/PathFindingThreadPool.rkt" (PathFindingThreadPool.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(lazy-require ["./UnitWaypointStrings.rkt" (UnitWaypointStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./UnitWaypointBehavior.rkt"))

(define UnitWaypointBehavior2%
  (class UnitWaypointBehavior%
    (super-new)
    (field [f_logUtil JR.null])
    (field [f_basicColorFactory JR.null])
    (field [f_layerDistanceUtil JR.null])
    (field [f_pathFindingThreadPool JR.null])
    (field [f_progressTimeDelayHelper JR.null])
    (field [f_wanderPathsList JR.null])
    (field [f_waypointPathRunnable JR.null])
    (field [f_sensorRange 0])
    (field [f_closeRange 0])
    (field [f_nextUnvisitedPathGeographicMapCellPosition JR.null])
    (field [f_afterNextUnvisitedPathGeographicMapCellPosition JR.null])
    (field [f_waitingOnTargetPath #f])
    (field [f_waitingOnWaypointPath #f])
    (field [f_targetWithoutCachedPathLayerInterface JR.null])
    (field [f_buildingSteeringVisitor JR.null])
    (define/override (jm_initRange_1 _weaponRange)
    (let ()
      (let/ec jreturn
        (super jm_initRange_1 _weaponRange)
        (set-field! f_closeRange this _weaponRange)
        (set-field! f_sensorRange this (JR.i32 (* _weaponRange 4)))
        (JR.className (get-field f_waypoint2LogHelperP (get-field f_associatedAdvancedRTSGameLayer this))))))
    (define/override (jm_getNextUnvisitedPathGeographicMapCellPosition_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_nextUnvisitedPathGeographicMapCellPosition this)))))
    (define/override (jm_isRunning_0)
    (let ()
      (let/ec jreturn
        (if (send (get-field f_waypointPathRunnable this) jm_isRunning_0)
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/override (jm_processTick_1 _allBinaryLayerManager)
    (let ()
      (let/ec jreturn
        (when (send (get-field f_waypointPathRunnable this) jm_isRunning_0)
            (begin
            (if (not (eq? (get-field f_waypointPathsListP this) (UnitWaypointBehavior2.jstatic_runningWaypointPathList)))
                (begin
                (send (get-field f_waypointPathRunnable this) jm_setRunning_1 #f)
                (if (get-field f_waitingOnTargetPath this)
                    (begin
                    (send this jm_setTargetPath_0))
                    (if (get-field f_waitingOnWaypointPath this)
                    (begin
                    (send this jm_setWaypointPath_1 (send (get-field f_waypointPathRunnable this) jm_getTargetLayer_0)))
                    (begin
                    (raise (JR.newException "Exception" "Should not happen"))))))
                (begin
                (jreturn (void))))))
        (send this jm_processTargetList_0)
        (if (not (send (get-field f_waypointPathRunnable this) jm_isRunning_0))
            (begin
            (send this jm_processWaypoint_0))
            (begin
            (jreturn (void))))
        (if (not (send (get-field f_waypointPathRunnable this) jm_isRunning_0))
            (begin
            (send this jm_processTargeting_0))
            (begin
            (jreturn (void))))
        (if (not (send (get-field f_waypointPathRunnable this) jm_isRunning_0))
            (begin
            (send this jm_teleportIfNoProgress_0))
            (begin
            (jreturn (void)))))))
    (define/public (jm_onEnemyMovement_1 _layerInterface)
    (let ([_anotherTargetDistance JR.null])
      (let/ec jreturn
        (set! _anotherTargetDistance (send (get-field f_layerDistanceUtil this) jm_getDistance_2 (get-field f_associatedAdvancedRTSGameLayer this) _layerInterface))
        (if (eq? _layerInterface (get-field f_currentTargetLayerInterfaceP this))
            (begin
            (send this jm_setCurrentTargetDistance_1 _anotherTargetDistance))
            (begin
            (send this jm_processPossibleTarget_2 _layerInterface _anotherTargetDistance))))))
    (define/public (jm_processPossibleTarget_2 _layerInterface _anotherTargetDistance)
    (let ([_isShorterThanCurrentTargetDistance JR.null][_isCurrentTargetDestroyed JR.null])
      (let/ec jreturn
        (set! _isShorterThanCurrentTargetDistance (> (send this jm_getCurrentTargetDistance_0) _anotherTargetDistance))
        (set! _isCurrentTargetDestroyed (and (not (eq? (get-field f_currentTargetLayerInterfaceP this) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))) (JR.className (get-field f_currentTargetLayerInterfaceP this))))
        (JR.className (get-field f_waypoint2LogHelperP (get-field f_associatedAdvancedRTSGameLayer this)))
        (if (and (and (send this jm_isWaypointListEmptyOrOnlyTargets_0) (send this jm_isInSensorRange_2 _layerInterface _anotherTargetDistance)) (or _isShorterThanCurrentTargetDistance _isCurrentTargetDestroyed))
            (begin
            (JR.className (get-field f_waypoint2LogHelperP (get-field f_associatedAdvancedRTSGameLayer this)))
            (send this jm_setTarget_2 _layerInterface _anotherTargetDistance))
            (when (and (send this jm_isCloseRange_2 _layerInterface _anotherTargetDistance) (or _isShorterThanCurrentTargetDistance _isCurrentTargetDestroyed))
            (begin
            (JR.className (get-field f_waypoint2LogHelperP (get-field f_associatedAdvancedRTSGameLayer this)))
            (send this jm_setTarget_2 _layerInterface _anotherTargetDistance)))))))
    (define/public (jm_teleportIfNoProgress_0)
    (let ([_geographicMapCellPosition JR.null])
      (let/ec jreturn
        (when (or (send this jm_isTrackingWaypoint_0) (JR.className (JR.className (get-field f_associatedAdvancedRTSGameLayer this))))
            (begin
            (when (and (send (get-field f_progressTimeDelayHelper this) jm_isTimeTNT_0) (not (eq? (get-field f_nextUnvisitedPathGeographicMapCellPosition this) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))))
                (begin
                (JR.className (get-field f_associatedAdvancedRTSGameLayer this))))
            (when (JR.className (send this jm_getCompleteTimeDelayHelper_0))
                (begin
                (set! _geographicMapCellPosition (JR.className (JR.className (get-field f_currentGeographicMapCellHistoryP this))))
                (JR.className (get-field f_associatedAdvancedRTSGameLayer this)))))))))
    (define/public (jm_setTarget_2 _layerInterface _anotherTargetDistance)
    (let ([_geographicMapCellPosition JR.null][_pathFindingLayerInterface JR.null][_waypoint JR.null][_list JR.null])
      (let/ec jreturn
        (JR.className (get-field f_waypoint2LogHelperP (get-field f_associatedAdvancedRTSGameLayer this)))
        (JR.className (JR.className (get-field f_associatedAdvancedRTSGameLayer this)))
        (JR.className (get-field f_associatedAdvancedRTSGameLayer this))
        (send this jm_setCurrentTargetDistance_1 _anotherTargetDistance)
        (send this jm_setCurrentTargetLayerInterface_1 _layerInterface)
        (send this jm_setTrackingWaypoint_1 #f)
        (JR.className (get-field f_targetList this))
        (when (and (not (send this jm_isCloseRange_2 _layerInterface _anotherTargetDistance)) (send this jm_canInsertWaypoint_2 0 (get-field f_currentTargetLayerInterfaceP this)))
            (begin
            (set! _geographicMapCellPosition (JR.className (get-field f_associatedAdvancedRTSGameLayer this)))
            (set! _pathFindingLayerInterface (get-field f_currentTargetLayerInterfaceP this))
            (set! _waypoint (JR.className (send _pathFindingLayerInterface jm_getWaypointBehavior_0)))
            (set! _list (send _waypoint jm_getPathsListFromCacheOnly_1 _geographicMapCellPosition))
            (send this jm_setWaypointPathsList_1 _list)
            (if (JR.null? (get-field f_waypointPathsListP this))
                (begin
                (set-field! f_targetWithoutCachedPathLayerInterface this (get-field f_currentTargetLayerInterfaceP this)))
                (when (not (= (JR.className (get-field f_waypointPathsListP this)) 0))
                (begin
                (send this jm_setTargetPath_0)))))))))
    (define/public (jm_setTargetPath_0)
    (let ()
      (let/ec jreturn
        (when (not (eq? (get-field f_currentTargetLayerInterfaceP this) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (begin
            (when (JR.className (get-field f_currentTargetLayerInterfaceP this))
                (begin
                (JR.className (get-field f_waypoint2LogHelperP (get-field f_associatedAdvancedRTSGameLayer this)))
                (JR.className (JR.className (get-field f_associatedAdvancedRTSGameLayer this)))
                (send this jm_clearTarget_0)
                (jreturn (void))))
            (when (eq? (get-field f_currentTargetLayerInterfaceP this) (send (get-field f_waypointPathRunnable this) jm_getTargetLayer_0))
                (begin
                (JR.className (get-field f_waypoint2LogHelperP (get-field f_associatedAdvancedRTSGameLayer this)))
                (send this jm_insertWaypoint_2 0 (get-field f_currentTargetLayerInterfaceP this))
                (send this jm_setRandomGeographicMapCellHistory_1 (get-field f_waypointPathsListP this)))))))))
    (define/override (jm_setGeographicMapCellHistoryPath_1 _geographicMapCellPositionBasicArrayList)
    (let ()
      (let/ec jreturn
        (send this jm_setCurrentPathGeographicMapCellPosition_1 (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (set-field! f_nextUnvisitedPathGeographicMapCellPosition this (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (super jm_setGeographicMapCellHistoryPath_1 _geographicMapCellPositionBasicArrayList))))
    (define/public (jm_processWaypoint_0)
    (let ([_size JR.null][_targetLayer JR.null][_geographicMapCellPosition JR.null][_list JR.null][_oldWaypointLayer JR.null])
      (let/ec jreturn
        (set! _size (JR.className (get-field f_targetList this)))
        (when (> _size 0)
            (begin
            (set! _targetLayer (JR.className (get-field f_targetList this)))
            (JR.className (get-field f_waypoint2LogHelperP (get-field f_associatedAdvancedRTSGameLayer this)))
            (if (send _targetLayer jm_isDestroyed_0)
                (begin
                (JR.className (JR.className (get-field f_associatedAdvancedRTSGameLayer this)))
                (send this jm_removeWaypoint_2 _targetLayer (get-field f_WAYPOINT_DESTROYED (get-field f_unitWaypointStrings this))))
                (begin
                (set! _geographicMapCellPosition (JR.className (get-field f_associatedAdvancedRTSGameLayer this)))
                (if (send this jm_isTrackingWaypoint_0)
                    (begin
                    (JR.className (get-field f_waypoint2LogHelperP (get-field f_associatedAdvancedRTSGameLayer this)))
                    (when (send this jm_visitIfAtMidPoint_1 _geographicMapCellPosition)
                        (begin
                        (JR.className (get-field f_waypoint2LogHelperP (get-field f_associatedAdvancedRTSGameLayer this)))))
                    (when (and (JR.className (get-field f_currentGeographicMapCellHistoryP this)) (not (eq? (get-field f_currentTargetLayerInterfaceP this) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))))
                        (begin
                        (set! _oldWaypointLayer (get-field f_currentTargetLayerInterfaceP this))
                        (JR.className (JR.className (send _oldWaypointLayer jm_getWaypointBehavior_0)))
                        (JR.className (JR.className (get-field f_associatedAdvancedRTSGameLayer this)))
                        (send this jm_removeWaypoint_2 (get-field f_currentTargetLayerInterfaceP this) (get-field f_ALL_VISITED (get-field f_unitWaypointStrings this))))))
                    (when (or (JR.null? (get-field f_currentTargetLayerInterfaceP this)) (get-field f_waypointOverridesAttacking this))
                    (begin
                    (set! _list (JR.className (JR.className (send _targetLayer jm_getWaypointBehavior_0))))
                    (send this jm_setWaypointPathsList_1 _list)
                    (when (JR.null? (get-field f_waypointPathsListP this))
                        (begin
                        (set-field! f_waitingOnWaypointPath this #t)
                        (JR.className (JR.className (get-field f_associatedAdvancedRTSGameLayer this)))
                        (send this jm_runWaypointPathTask_1 _targetLayer)
                        (jreturn (void))))
                    (send this jm_setWaypointPath_1 _targetLayer)))))))))))
    (define/public (jm_wander_0)
    (let ()
      (let/ec jreturn
        (when (JR.className (get-field f_currentGeographicMapCellHistoryP this))
            (begin
            (JR.className (get-field f_waypoint2LogHelperP (get-field f_associatedAdvancedRTSGameLayer this)))
            (JR.className (JR.className (get-field f_associatedAdvancedRTSGameLayer this)))
            (send (get-field f_wanderPathsList this) jm_clear_0)
            (send (get-field f_wanderPathsList this) jm_add_1 (JR.className (get-field f_associatedAdvancedRTSGameLayer this)))
            (send this jm_setRandomGeographicMapCellHistory_1 (get-field f_wanderPathsList this))))
        (send this jm_visitIfAtMidPoint_1 (send this jm_getCurrentPathGeographicMapCellPosition_0))
        (send this jm_updateCurrentPathGeographicMapCellPosition_0)
        (JR.className (get-field f_associatedAdvancedRTSGameLayer this)))))
    (define/public (jm_visitIfAtMidPoint_1 _geographicMapCellPosition)
    (let ([_unitLayer JR.null][_point JR.null][_afterNextPoint JR.null][_beyondMidPoint JR.null])
      (let/ec jreturn
        (set! _unitLayer (get-field f_associatedAdvancedRTSGameLayer this))
        (when (and (not (eq? _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) (eq? (get-field f_nextUnvisitedPathGeographicMapCellPosition this) _geographicMapCellPosition))
            (begin
            (set! _point (send _geographicMapCellPosition jm_getMidPoint_0))
            (set! _afterNextPoint (send (get-field f_afterNextUnvisitedPathGeographicMapCellPosition this) jm_getMidPoint_0))
            (set! _beyondMidPoint #t)
            (if (= (send _geographicMapCellPosition jm_getColumn_0) (send (get-field f_afterNextUnvisitedPathGeographicMapCellPosition this) jm_getColumn_0))
                (begin
                (void))
                (if (< (send _point jm_getX_0) (send _afterNextPoint jm_getX_0))
                (begin
                (when (< (JR.i32 (+ (send _unitLayer jm_getXP_0) (send _unitLayer jm_getHalfWidth_0))) (send _point jm_getX_0))
                    (begin
                    (set! _beyondMidPoint #f))))
                (begin
                (when (> (JR.i32 (+ (send _unitLayer jm_getXP_0) (send _unitLayer jm_getHalfWidth_0))) (send _point jm_getX_0))
                    (begin
                    (set! _beyondMidPoint #f))))))
            (if (= (send _geographicMapCellPosition jm_getRow_0) (send (get-field f_afterNextUnvisitedPathGeographicMapCellPosition this) jm_getRow_0))
                (begin
                (void))
                (if (< (send _point jm_getY_0) (send _afterNextPoint jm_getY_0))
                (begin
                (when (< (JR.i32 (+ (send _unitLayer jm_getYP_0) (send _unitLayer jm_getHalfHeight_0))) (send _point jm_getY_0))
                    (begin
                    (set! _beyondMidPoint #f))))
                (begin
                (when (> (JR.i32 (+ (send _unitLayer jm_getYP_0) (send _unitLayer jm_getHalfHeight_0))) (send _point jm_getY_0))
                    (begin
                    (set! _beyondMidPoint #f))))))
            (when _beyondMidPoint
                (begin
                (jreturn (JR.className (get-field f_currentGeographicMapCellHistoryP this)))))))
        (jreturn #f))))
    (define/public (jm_processTargetList_0)
    (let ([_layerInterface JR.null][_index JR.null])
      (let/ec jreturn
        (set-field! f_targetWithoutCachedPathLayerInterface this (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
        (begin
            (set! _index (JR.i32 (- (JR.className (send this jm_getPossibleTargetList_0)) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _layerInterface (JR.className (send this jm_getPossibleTargetList_0)))
            (if (send _layerInterface jm_isDestroyed_0)
                (begin
                (JR.className (send this jm_getPossibleTargetList_0)))
                (begin
                (send this jm_onEnemyMovement_1 _layerInterface))))
                (set! _index (JR.i32 (- _index 1))) (jloop)))))
        (when (not (eq? (get-field f_targetWithoutCachedPathLayerInterface this) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (begin
            (set-field! f_waitingOnTargetPath this #t)
            (JR.className (JR.className (get-field f_associatedAdvancedRTSGameLayer this)))
            (send this jm_runWaypointPathTask_1 (get-field f_currentTargetLayerInterfaceP this))))
        (JR.className (send this jm_getPossibleTargetList_0)))))
    (define/public (jm_processTargeting_0)
    (let ([_dx JR.null][_dy JR.null][_point JR.null])
      (let/ec jreturn
        (if (and (not (eq? (get-field f_currentTargetLayerInterfaceP this) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))) (or (send this jm_isInSensorRange_2 (get-field f_currentTargetLayerInterfaceP this) (send this jm_getCurrentTargetDistance_0)) (send this jm_isTrackingWaypoint_0)))
            (begin
            (when (JR.className (get-field f_currentTargetLayerInterfaceP this))
                (begin
                (JR.className (get-field f_waypoint2LogHelperP (get-field f_associatedAdvancedRTSGameLayer this)))
                (JR.className (JR.className (get-field f_associatedAdvancedRTSGameLayer this)))
                (send this jm_clearTarget_0)
                (jreturn (void))))
            (set! _dx 0)
            (set! _dy 0)
            (if (send this jm_isTrackingWaypoint_0)
                (begin
                (send this jm_updateCurrentPathGeographicMapCellPosition_0)
                (set! _point (send (get-field f_nextUnvisitedPathGeographicMapCellPosition this) jm_getMidPoint_0))
                (set! _dx (JR.i32 (- (JR.i32 (+ (JR.className (get-field f_associatedAdvancedRTSGameLayer this)) (JR.className (get-field f_associatedAdvancedRTSGameLayer this)))) (send _point jm_getX_0))))
                (set! _dy (JR.i32 (- (JR.i32 (+ (JR.className (get-field f_associatedAdvancedRTSGameLayer this)) (JR.className (get-field f_associatedAdvancedRTSGameLayer this)))) (send _point jm_getY_0))))
                (JR.className (get-field f_waypoint2LogHelperP (get-field f_associatedAdvancedRTSGameLayer this))))
                (begin
                (JR.className (get-field f_waypoint2LogHelperP (get-field f_associatedAdvancedRTSGameLayer this)))
                (set! _dx (JR.i32 (- (JR.i32 (+ (JR.className (get-field f_associatedAdvancedRTSGameLayer this)) (JR.className (get-field f_associatedAdvancedRTSGameLayer this)))) (JR.i32 (+ (JR.className (get-field f_currentTargetLayerInterfaceP this)) (JR.className (get-field f_currentTargetLayerInterfaceP this)))))))
                (set! _dy (JR.i32 (- (JR.i32 (+ (JR.className (get-field f_associatedAdvancedRTSGameLayer this)) (JR.className (get-field f_associatedAdvancedRTSGameLayer this)))) (JR.i32 (+ (JR.className (get-field f_currentTargetLayerInterfaceP this)) (JR.className (get-field f_currentTargetLayerInterfaceP this)))))))))
            (JR.className (get-field f_associatedAdvancedRTSGameLayer this)))
            (begin
            (if (JR.className (JR.className (get-field f_associatedAdvancedRTSGameLayer this)))
                (begin
                (send this jm_wander_0))
                (begin
                (when (get-field f_showMoreCaptionStates (get-field f_associatedAdvancedRTSGameLayer this))
                    (begin
                    (JR.className (JR.className (get-field f_associatedAdvancedRTSGameLayer this)))))
                (JR.className (get-field f_associatedAdvancedRTSGameLayer this)))))))))
    (define/public (jm_updateCurrentPathGeographicMapCellPosition_0)
    (let ()
      (let/ec jreturn
        (send this jm_setLastPathGeographicMapCellPosition_1 (send this jm_getCurrentPathGeographicMapCellPosition_0))
        (send this jm_setCurrentPathGeographicMapCellPosition_1 (get-field f_nextUnvisitedPathGeographicMapCellPosition this))
        (set-field! f_nextUnvisitedPathGeographicMapCellPosition this (JR.className (get-field f_currentGeographicMapCellHistoryP this)))
        (set-field! f_afterNextUnvisitedPathGeographicMapCellPosition this (JR.className (get-field f_currentGeographicMapCellHistoryP this)))
        (when (not (eq? (send this jm_getCurrentPathGeographicMapCellPosition_0) (get-field f_nextUnvisitedPathGeographicMapCellPosition this)))
            (begin
            (send (get-field f_progressTimeDelayHelper this) jm_setStartTimeTNT_0))))))
    (define/public (jm_setWaypointPath_1 _waypointLayer)
    (let ([_MAX JR.null])
      (let/ec jreturn
        (if (not (= (JR.className (get-field f_waypointPathsListP this)) 0))
            (begin
            (send this jm_setCurrentTargetLayerInterface_1 _waypointLayer)
            (set! _MAX (Integer.jstatic_MAX_VALUE))
            (send this jm_setCurrentTargetDistance_1 _MAX)
            (send this jm_setRandomGeographicMapCellHistory_1 (get-field f_waypointPathsListP this)))
            (begin
            (JR.className (JR.className (send _waypointLayer jm_getWaypointBehavior_0)))
            (JR.className (JR.className (get-field f_associatedAdvancedRTSGameLayer this)))
            (send this jm_removeWaypoint_2 _waypointLayer (get-field f_ALREADY_THERE (get-field f_unitWaypointStrings this))))))))
    (define/public (jm_runWaypointPathTask_1 _waypointLayer)
    (let ()
      (let/ec jreturn
        (send this jm_setWaypointPathsList_1 (UnitWaypointBehavior2.jstatic_runningWaypointPathList))
        (when (send (get-field f_waypointPathRunnable this) jm_isRunning_0)
            (begin
            (raise (JR.newException "Exception" "Should never be running here"))))
        (send (get-field f_waypointPathRunnable this) jm_setRunning_1 #t)
        (send (get-field f_waypointPathRunnable this) jm_setUnitLayer_1 (get-field f_associatedAdvancedRTSGameLayer this))
        (send (get-field f_waypointPathRunnable this) jm_setTargetLayer_1 _waypointLayer)
        (send (get-field f_pathFindingThreadPool this) jm_runTask_1 (get-field f_waypointPathRunnable this)))))
    (define/public (jm_removeWaypoint_2 _waypointLayer _reason)
    (let ()
      (let/ec jreturn
        (JR.className (get-field f_waypoint2LogHelperP (get-field f_associatedAdvancedRTSGameLayer this)))
        (JR.className (get-field f_targetList this))
        (JR.className (get-field f_waypoint2LogHelperP (get-field f_associatedAdvancedRTSGameLayer this)))
        (when (eq? (get-field f_currentTargetLayerInterfaceP this) _waypointLayer)
            (begin
            (JR.className (get-field f_waypoint2LogHelperP (get-field f_associatedAdvancedRTSGameLayer this)))
            (send this jm_clearTarget_0))))))
    (define/override (jm_clearTarget_0)
    (let ([_MAX JR.null])
      (let/ec jreturn
        (JR.className (get-field f_waypoint2LogHelperP (get-field f_associatedAdvancedRTSGameLayer this)))
        (send this jm_setCurrentTargetLayerInterface_1 (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
        (send this jm_setTrackingWaypoint_1 #f)
        (set! _MAX (Integer.jstatic_MAX_VALUE))
        (send this jm_setCurrentTargetDistance_1 _MAX)
        (send (TrackingEventHandler.jm_getInstance_0) jm_fireEvent_1 (JR.className (get-field f_associatedAdvancedRTSGameLayer this))))))
    (define/override (jm_isWaypointListEmptyOrOnlyTargets_0)
    (let ([_list JR.null][_layerInterface JR.null][_index JR.null])
      (let/ec jreturn
        (set! _list (get-field f_targetList this))
        (when (= (send _list jm_size_0) 0)
            (begin
            (jreturn #t)))
        (begin
            (set! _index (JR.i32 (- (send _list jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _layerInterface (send _list jm_get_1 _index))
            (when (send _layerInterface jm_isWaypointListEmptyOrOnlyTargets_0)
                (begin
                (jreturn #f))))
                (set! _index (JR.i32 (- _index 1))) (jloop)))))
        (jreturn #t))))
    (define/public (jm_isCloseRange_2 _layerInterface _targetDistance)
    (let ()
      (let/ec jreturn
        (jreturn (< _targetDistance (JR.i32 (+ (get-field f_closeRange this) (send _layerInterface jm_getHalfHeight_0))))))))
    (define/override (jm_isInSensorRange_2 _layerInterface _targetDistance)
    (let ()
      (let/ec jreturn
        (jreturn (< _targetDistance (JR.i32 (+ (get-field f_sensorRange this) (send _layerInterface jm_getHalfHeight_0))))))))
    (define/override (jm_getCurrentTargetingStateString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (when (not (eq? (get-field f_currentTargetLayerInterfaceP this) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (begin
            (send _stringBuffer jm_append_1 (UnitWaypointBehavior2.jstatic_TARGET_LAYER))
            (send _stringBuffer jm_append_1 (get-field f_SPACE (get-field f_commonSeps this)))
            (send _stringBuffer jm_append_1 (JR.className (get-field f_currentTargetLayerInterfaceP this)))
            (send _stringBuffer jm_append_1 " with ")
            (send _stringBuffer jm_append_1 (UnitWaypointBehavior2.jstatic_TARGET_DISTANCE))
            (send _stringBuffer jm_append_1 (get-field f_SPACE (get-field f_commonSeps this)))
            (send _stringBuffer jm_appendint_1 (send this jm_getCurrentTargetDistance_0))))
        (jreturn (send _stringBuffer jm_toString_0)))))
    (define/override (jm_addWaypointFromUser_1 _advancedRTSGameLayer)
    (let ()
      (let/ec jreturn
        (when (send _advancedRTSGameLayer jm_isDestroyed_0)
            (begin
            (raise (JR.newException "Exception" (JR.concat "Trying to add a dead: " (JR.str _advancedRTSGameLayer))))))
        (JR.className (get-field f_waypoint2LogHelperP (get-field f_associatedAdvancedRTSGameLayer this)))
        (JR.className (get-field f_targetList this))
        (JR.className (get-field f_targetList this))
        (send this jm_clearTarget_0))))
    (define/override (jm_addBuildingChase_2 _allbinaryLayer _cellPosition)
    (let ()
      (let/ec jreturn
        (when (not (JR.className (send (get-field f_buildingSteeringVisitor this) jm_getList_0)))
            (begin
            (JR.className (send (get-field f_buildingSteeringVisitor this) jm_getList_0))
            (JR.className (send (get-field f_buildingSteeringVisitor this) jm_getPositionList_0))))
        (when (not (JR.className (send this jm_getSteeringVisitorList_0)))
            (begin
            (JR.className (send this jm_getSteeringVisitorList_0)))))))
    (define/public (jm_buildingChase_2 _allbinaryLayer _cellPosition)
    (let ()
      (let/ec jreturn
        (jreturn (JR.className (get-field f_associatedAdvancedRTSGameLayer this))))))))
(define (UnitWaypointBehavior2.jclassValue) UnitWaypointBehavior2%)

(JR.registerClass! UnitWaypointBehavior2% UnitWaypointBehavior% #f)

(define UnitWaypointBehavior2.jcell_runningWaypointPathList 'jnone)
(define (UnitWaypointBehavior2.jstatic_runningWaypointPathList)
  (JR.clinitChain UnitWaypointBehavior%)
  (when (eq? UnitWaypointBehavior2.jcell_runningWaypointPathList 'jnone) (set! UnitWaypointBehavior2.jcell_runningWaypointPathList (BasicArrayListD.jnew_0)))
  UnitWaypointBehavior2.jcell_runningWaypointPathList)
(define (UnitWaypointBehavior2.jsetstatic_runningWaypointPathList value)
  (JR.clinitChain UnitWaypointBehavior%) (set! UnitWaypointBehavior2.jcell_runningWaypointPathList value))

(define UnitWaypointBehavior2.jcell_TARGET_DISTANCE 'jnone)
(define (UnitWaypointBehavior2.jstatic_TARGET_DISTANCE)
  (JR.clinitChain UnitWaypointBehavior%)
  (when (eq? UnitWaypointBehavior2.jcell_TARGET_DISTANCE 'jnone) (set! UnitWaypointBehavior2.jcell_TARGET_DISTANCE "Target Distance"))
  UnitWaypointBehavior2.jcell_TARGET_DISTANCE)
(define (UnitWaypointBehavior2.jsetstatic_TARGET_DISTANCE value)
  (JR.clinitChain UnitWaypointBehavior%) (set! UnitWaypointBehavior2.jcell_TARGET_DISTANCE value))

(define UnitWaypointBehavior2.jcell_TARGET_LAYER 'jnone)
(define (UnitWaypointBehavior2.jstatic_TARGET_LAYER)
  (JR.clinitChain UnitWaypointBehavior%)
  (when (eq? UnitWaypointBehavior2.jcell_TARGET_LAYER 'jnone) (set! UnitWaypointBehavior2.jcell_TARGET_LAYER "Target Layer"))
  UnitWaypointBehavior2.jcell_TARGET_LAYER)
(define (UnitWaypointBehavior2.jsetstatic_TARGET_LAYER value)
  (JR.clinitChain UnitWaypointBehavior%) (set! UnitWaypointBehavior2.jcell_TARGET_LAYER value))

(define (UnitWaypointBehavior2.jinit_2 this _ownerAdvancedRTSGameLayer _fakeWaypoint)
  (UnitWaypointBehavior.jinit_2 this _ownerAdvancedRTSGameLayer _fakeWaypoint)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_unitWaypointStrings this (UnitWaypointStrings.jm_getInstance_0))
    (set-field! f_basicColorFactory this (BasicColorFactory.jm_getInstance_0))
    (set-field! f_layerDistanceUtil this (LayerDistanceUtil.jm_getInstance_0))
    (set-field! f_pathFindingThreadPool this (PathFindingThreadPool.jm_getInstance_0))
    
    
    
    (set-field! f_sensorRange this 0)
    (set-field! f_closeRange this 0)
    (set-field! f_nextUnvisitedPathGeographicMapCellPosition this (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (set-field! f_afterNextUnvisitedPathGeographicMapCellPosition this (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    
    
    (set-field! f_targetWithoutCachedPathLayerInterface this (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
    (set-field! f_buildingSteeringVisitor this (UnitWaypointBehavior2_BuildingSteeringVisitor.jnew_0))
    (let ([_features JR.null])
      (let/ec jreturn
        (void)
        (set-field! f_progressTimeDelayHelper this (TimeDelayHelper.jnew_1 5000))
        (set-field! f_wanderPathsList this (BasicArrayListD.jnew_0))
        (set! _features (Features.jm_getInstance_0))
        (set-field! f_waypointPathRunnable this (if (J2MEUtil.jm_isHTML_0) (MultipassWaypointPathRunnable.jnew_0) (WaypointPathRunnable.jnew_0))))))
(define (UnitWaypointBehavior2.jnew_2 _ownerAdvancedRTSGameLayer _fakeWaypoint)
  (JR.clinitChain UnitWaypointBehavior%)
  (define this (new UnitWaypointBehavior2% [jclass "UnitWaypointBehavior2"]))
  (UnitWaypointBehavior2.jinit_2 this _ownerAdvancedRTSGameLayer _fakeWaypoint)
  this)

(define UnitWaypointBehavior2_BuildingSteeringVisitor%
  (class SteeringVisitor%
    (super-new)
    (field [f_positionList JR.null])
    (define/override (jm_visit_1 _anyType)
    (let ([_logUtil JR.null][_allbinaryLayer JR.null][_cellPosition JR.null][_clear JR.null][_commonStrings JR.null])
      (let/ec jreturn
            (set! _logUtil (LogUtil.jm_getInstance_0))
            (with-handlers ([(lambda (jerror) #t) (lambda (_e)
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (send _logUtil jm_put_4 (get-field f_EXCEPTION _commonStrings) this "visit" _e)
                (jreturn (get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))])
                (when (> (JR.className (send this jm_getList_0)) 0)
                    (begin
                    (set! _allbinaryLayer (JR.className (send this jm_getList_0)))
                    (set! _cellPosition (send (send this jm_getPositionList_0) jm_get_1 0))
                    (set! _clear (send this jm_buildingChase_2 _allbinaryLayer _cellPosition))
                    (when _clear
                        (begin
                        (JR.className (send this jm_getList_0))
                        (send (get-field f_positionList this) jm_clear_0)
                        (jreturn (get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))))
                    (jreturn (get-field f_FALSE (BooleanFactory.jm_getInstance_0)))))
                (jreturn (get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))))))
    (define/public (jm_getPositionList_0)
    (let ()
      (let/ec jreturn
            (jreturn (get-field f_positionList this)))))))
(define (UnitWaypointBehavior2_BuildingSteeringVisitor.jclassValue) UnitWaypointBehavior2_BuildingSteeringVisitor%)

(JR.registerClass! UnitWaypointBehavior2_BuildingSteeringVisitor% SteeringVisitor% #f)

(define (UnitWaypointBehavior2_BuildingSteeringVisitor.jinit_0 this)
  (SteeringVisitor.jinit_0 this)
        (set-field! f_positionList this (BasicArrayListD.jnew_0))
  (void))
(define (UnitWaypointBehavior2_BuildingSteeringVisitor.jnew_0)
  (JR.clinitChain SteeringVisitor%)
  (define this (new UnitWaypointBehavior2_BuildingSteeringVisitor% [jclass "UnitWaypointBehavior2_BuildingSteeringVisitor"]))
  (UnitWaypointBehavior2_BuildingSteeringVisitor.jinit_0 this)
  this)




