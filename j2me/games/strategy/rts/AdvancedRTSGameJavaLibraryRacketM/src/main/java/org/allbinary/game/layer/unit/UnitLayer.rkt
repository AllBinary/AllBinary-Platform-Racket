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
  "../../../../../org/allbinary/game/layer/AdvancedRTSGameLayer.rkt"
  "../../../../../org/allbinary/game/layer/building/event/BuildingEventListenerInterface.rkt"
  "../../../../../org/allbinary/game/tracking/TrackingEventListenerInterface.rkt"
  "../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../javax/microedition/lcdui/Canvas.rkt" (Canvas.jstatic_KEY_POUND Canvas.jstatic_DOWN Canvas.jstatic_LEFT Canvas.jstatic_RIGHT Canvas.jstatic_KEY_NUM0 Canvas.jstatic_UP)])
(lazy-require ["../../../../../org/allbinary/J2MEUtil.rkt" (J2MEUtil.jm_isHTML_0)])
(lazy-require ["../../../../../org/allbinary/ag/weapon/media/audio/ExplosionBasicSound.rkt" (ExplosionBasicSound.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.rkt" (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/animation/NullAnimationFactory.rkt" (NullAnimationFactory.jm_getFactoryInstance_0)])
(lazy-require ["../../../../../org/allbinary/animation/NullIndexedAnimationFactory.rkt" (NullIndexedAnimationFactory.jm_getFactoryInstance_0)])
(lazy-require ["../../../../../org/allbinary/animation/caption/CaptionAnimationHelper.rkt" (CaptionAnimationHelper.jnew_5)])
(lazy-require ["../../../../../org/allbinary/animation/vector/AdjustedCircleAnimation.rkt" (AdjustedCircleAnimation.jm_createW_4)])
(lazy-require ["../../../../../org/allbinary/game/combat/damage/DamageFloaters.rkt" (DamageFloaters.jnew_0)])
(lazy-require ["../../../../../org/allbinary/game/combat/damage/PtsDamageFloaters.rkt" (PtsDamageFloaters.jnew_1)])
(lazy-require ["../../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/configuration/feature/GameFeatureFactory.rkt" (GameFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/graphics/hud/BasicHudFactory.rkt" (BasicHudFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/health/HealthBar.rkt" (HealthBar.jnew_4)])
(lazy-require ["../../../../../org/allbinary/game/health/HealthBarTwodAnimation.rkt" (HealthBarTwodAnimation.jnew_2)])
(lazy-require ["../../../../../org/allbinary/game/identification/GroupCommonFactory.rkt" (GroupCommonFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/input/event/GameKeyEvent.rkt" (GameKeyEvent.jstatic_NONE)])
(lazy-require ["../../../../../org/allbinary/game/input/event/GameKeyEventFactory.rkt" (GameKeyEventFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/input/event/GameKeyEventUtil.rkt" (GameKeyEventUtil.jm_getKey_1)])
(lazy-require ["../../../../../org/allbinary/game/input/form/VisibleCellPositionsSingleton.rkt" (VisibleCellPositionsSingleton.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/input/form/WaypointRTSFormInput.rkt" (WaypointRTSFormInput.jnew_2)])
(lazy-require ["../../../../../org/allbinary/game/layer/AllBinaryGameLayerManager.rkt" (AllBinaryGameLayerManager.jstatic_ID)])
(lazy-require ["../../../../../org/allbinary/game/layer/LayerCaptionResources.rkt" (LayerCaptionResources.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/LinePathRelativeAnimation.rkt" (LinePathRelativeAnimation.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/PathAnimation.rkt" (PathAnimation.jnew_2)])
(lazy-require ["../../../../../org/allbinary/game/layer/RTSLayer2LogHelper.rkt" (RTSLayer2LogHelper.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/RTSLayer2SelectedLogHelper.rkt" (RTSLayer2SelectedLogHelper.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/RTSLayerHudPaintable.rkt" (RTSLayerHudPaintable.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/RTSLayerLogHelper.rkt" (RTSLayerLogHelper.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/RTSLayerSelectedLogHelper.rkt" (RTSLayerSelectedLogHelper.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/SensorActionFactory.rkt" (SensorActionFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/TiledLayerUtil.rkt" (TiledLayerUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/building/event/BuildingEventHandler.rkt" (BuildingEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/capital/event/CapitalEvent.rkt" (CapitalEvent.jnew_1)])
(lazy-require ["../../../../../org/allbinary/game/layer/capital/event/CapitalEventHandlerFactory.rkt" (CapitalEventHandlerFactory.jm_getInstance_1)])
(lazy-require ["../../../../../org/allbinary/game/layer/geographic/map/LayerPartialCellPositionsUtil.rkt" (LayerPartialCellPositionsUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/special/SpecialDownGameInputProcessor.rkt" (SpecialDownGameInputProcessor.jnew_1)])
(lazy-require ["../../../../../org/allbinary/game/layer/special/SpecialFireGameInputProcessor.rkt" (SpecialFireGameInputProcessor.jnew_1)])
(lazy-require ["../../../../../org/allbinary/game/layer/special/SpecialLeftGameInputProcessor.rkt" (SpecialLeftGameInputProcessor.jnew_1)])
(lazy-require ["../../../../../org/allbinary/game/layer/special/SpecialRightGameInputProcessor.rkt" (SpecialRightGameInputProcessor.jnew_1)])
(lazy-require ["../../../../../org/allbinary/game/layer/special/SpecialUpGameInputProcessor.rkt" (SpecialUpGameInputProcessor.jnew_1)])
(lazy-require ["../../../../../org/allbinary/game/layer/waypoint/MultipassNoCacheWaypoint.rkt" (MultipassNoCacheWaypoint.jnew_2)])
(lazy-require ["../../../../../org/allbinary/game/layer/waypoint/NoCacheWaypoint.rkt" (NoCacheWaypoint.jnew_2)])
(lazy-require ["../../../../../org/allbinary/game/layer/waypoint/event/WaypointEventHandlerFactory.rkt" (WaypointEventHandlerFactory.jm_getInstance_1)])
(lazy-require ["../../../../../org/allbinary/game/tracking/TrackingEvent.rkt" (TrackingEvent.jnew_1)])
(lazy-require ["../../../../../org/allbinary/game/tracking/TrackingEventHandler.rkt" (TrackingEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/CellPositionFactory.rkt" (CellPositionFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/paint/NullPaintable.rkt" (NullPaintable.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/layer/Layer.rkt" (Layer.jstatic_ID)])
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/math/BasicDecimal.rkt" (BasicDecimal.jnew_1)])
(lazy-require ["../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/math/AngleFactory.rkt" (AngleFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/math/FrameUtil.rkt" (FrameUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/math/LayerDistanceUtil.rkt" (LayerDistanceUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/audio/AttackSound.rkt" (AttackSound.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/audio/SecondaryPlayerQueueFactory.rkt" (SecondaryPlayerQueueFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.rkt" (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)])
(lazy-require ["../../../../../org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory.rkt" (DropCellPositionHistory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonPhoneStrings.rkt" (CommonPhoneStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListS.rkt" (BasicArrayListS.jnew_1)])
(lazy-require ["./CollidableUnitBehavior.rkt" (CollidableUnitBehavior.jnew_1)])
(lazy-require ["./UnitWaypointBehavior2.rkt" (UnitWaypointBehavior2.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/layer/AdvancedRTSGameLayer.rkt"))
(provide (all-from-out "../../../../../org/allbinary/game/layer/building/event/BuildingEventListenerInterface.rkt"))
(provide (all-from-out "../../../../../org/allbinary/game/tracking/TrackingEventListenerInterface.rkt"))

(define UnitLayer%
  (class AdvancedRTSGameLayer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.unit.UnitLayer")
    (field [f_basicColorFactory JR.null])
    (field [f_groupCommonFactory JR.null])
    (field [f_layerPartialCellPositionsUtil JR.null])
    (field [f_angleFactory JR.null])
    (field [f_cellPositionFactory JR.null])
    (field [f_maxResourceLoad 0])
    (field [f_vehicleProperties JR.null])
    (field [f_accelerationBasicDecimal JR.null])
    (field [f_decelerationBasicDecimal JR.null])
    (field [f_trackingEvent JR.null])
    (field [f_damageFloaters JR.null])
    (field [f_damageFloatersPaintableInterface JR.null])
    (field [f_healthBar JR.null])
    (field [f_moveSoundInterface JR.null])
    (field [f_initResourceAnimation JR.null])
    (field [f_resourceAnimation JR.null])
    (field [f_initPathAnimation JR.null])
    (field [f_pathAnimation JR.null])
    (field [f_captionAnimationHelper JR.null])
    (field [f_decalAnimation JR.null])
    (field [f_waypointLayerInterfaceFactoryInterface JR.null])
    (field [f_resourceLoad 0])
    (field [f_weaponRange 0])
    (field [f_rtsLogHelper JR.null])
    (field [f_rotationAnimationInterfaceP JR.null])
    (field [f_movementAngle JR.null])
    (field [f_steeringInsideGeographicMapCellPosition JR.null])
    (field [f_sensorGeographicMapCellPositionList JR.null])
    (field [f_CAPITAL_EVENT JR.null])
    (define/override (jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
    (let ()
      (let/ec jreturn
        (super jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
        (JR.send (JR.get-field f_initPathAnimation this) jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager))))
    (define/override (jm_updateWaypointBehavior_1 _geographicMapInterface)
    (let ([_hashtable JR.null][_features JR.null][_waypoint JR.null])
      (let/ec jreturn
        (set! _hashtable (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0))
        (JR.send _hashtable jm_put_2 (JR.get-field f_ID (JR.get-field f_groupCommonFactory this)) (JR.send this jm_getGroupInterface_0))
        (JR.send _hashtable jm_put_2 (Layer.jstatic_ID) this)
        (JR.send _hashtable jm_put_2 (AllBinaryGameLayerManager.jstatic_ID) (JR.get-field f_allBinaryGameLayerManagerP this))
        (JR.send this jm_setWaypointBehavior_1 (UnitWaypointBehavior2.jnew_2 this (JR.send (JR.get-field f_waypointLayerInterfaceFactoryInterface this) jm_getNextInstance_4 _hashtable (JR.get-field f_x this) (JR.get-field f_y this) (JR.get-field f_z this))))
        (set! _features (Features.jm_getInstance_0))
        (set! _waypoint (if (J2MEUtil.jm_isHTML_0) (MultipassNoCacheWaypoint.jnew_2 this (AttackSound.jm_getInstance_0)) (NoCacheWaypoint.jnew_2 this (AttackSound.jm_getInstance_0))))
        (JR.send (JR.send this jm_getWaypointBehavior_0) jm_setWaypoint_1 _waypoint)
        (super jm_updateWaypointBehavior_1 _geographicMapInterface)
        (JR.send this jm_initRangeHack_0))))
    (define/override (jm_construct_1 _rtsPlayerLayerInterface)
    (let ()
      (let/ec jreturn
        (super jm_construct_1 _rtsPlayerLayerInterface)
        (JR.send (TrackingEventHandler.jm_getInstance_0) jm_addListenerInterface_1 this)
        (JR.send (WaypointEventHandlerFactory.jm_getInstance_1 (vector-ref (JR.send this jm_getGroupInterface_0) 0)) jm_addListenerInterface_1 (JR.send this jm_getUnitWaypointBehavior_0))
        (JR.send (BuildingEventHandler.jm_getInstance_0) jm_addListenerInterface_1 this)
        (JR.send (JR.send this jm_getUnitWaypointBehavior_0) jm_setCurrentPathGeographicMapCellPosition_1 (JR.send this jm_getCurrentGeographicMapCellPosition_0))
        (JR.send this jm_updateSensorGeographicMapCellPositionList_0)
        (JR.send (JR.send this jm_getUnitWaypointBehavior_0) jm_setLastPathGeographicMapCellPosition_1 (JR.send (JR.send this jm_getUnitWaypointBehavior_0) jm_getCurrentPathGeographicMapCellPosition_0)))))
    (define/public (jm_updateSensorGeographicMapCellPositionList_0)
    (let ([_currentGeographicMapCellPosition JR.null][_sensorRange JR.null][_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null][_tiledLayer JR.null][_totalCells JR.null][_geographicMapCellPositionFactory JR.null][_column JR.null][_row JR.null][_lastColumn JR.null][_lastRow JR.null][_firstColumn JR.null][_firstRow JR.null][_geographicMapCellPosition JR.null][_index2 JR.null][_index JR.null])
      (let/ec jreturn
        (when (JR.send (VisibleCellPositionsSingleton.jm_getInstance_0) jm_shouldProcess_0)
            (begin
            (set! _currentGeographicMapCellPosition (JR.send this jm_getCurrentGeographicMapCellPosition_0))
            (JR.send (JR.get-field f_sensorGeographicMapCellPositionList this) jm_clear_0)
            (JR.send (JR.get-field f_sensorGeographicMapCellPositionList this) jm_add_1 _currentGeographicMapCellPosition)
            (set! _sensorRange (JR.i32 (* (JR.get-field f_weaponRange this) (UnitLayer.jstatic_SENSOR_RANGE_MULTIPLIER))))
            (set! _geographicMapCompositeInterface (JR.get-field f_allBinaryGameLayerManagerP this))
            (set! _geographicMapInterface (vector-ref (JR.send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
            (set! _tiledLayer (JR.send _geographicMapInterface jm_getAllBinaryTiledLayer_0))
            (set! _totalCells (JR.idiv (JR.idiv _sensorRange (JR.send _tiledLayer jm_getCellHeight_0)) 2))
            (set! _geographicMapCellPositionFactory (JR.send _geographicMapInterface jm_getGeographicMapCellPositionFactory_0))
            (set! _column (JR.send _currentGeographicMapCellPosition jm_getColumn_0))
            (set! _row (JR.send _currentGeographicMapCellPosition jm_getRow_0))
            (set! _lastColumn (JR.i32 (+ _column _totalCells)))
            (set! _lastRow (JR.i32 (+ _row _totalCells)))
            (when (> _lastColumn (JR.send _tiledLayer jm_getColumns_0))
                (begin
                (set! _lastColumn (JR.send _tiledLayer jm_getColumns_0))))
            (when (> _lastRow (JR.send _tiledLayer jm_getRows_0))
                (begin
                (set! _lastRow (JR.send _tiledLayer jm_getRows_0))))
            (set! _firstColumn (JR.i32 (- _column _totalCells)))
            (set! _firstRow (JR.i32 (- _row _totalCells)))
            (when (< _firstColumn 0)
                (begin
                (set! _firstColumn 0)))
            (when (< _firstRow 0)
                (begin
                (set! _firstRow 0)))
            (begin
                (set! _index (JR.i32 (- _lastColumn 1)))
                (let/ec jbreak (let jloop () (when (>= _index _firstColumn)
                    (let/ec jcontinue
                (begin
                    (set! _index2 (JR.i32 (- _lastRow 1)))
                    (let/ec jbreak (let jloop () (when (>= _index2 _firstRow)
                        (let/ec jcontinue
                    (set! _geographicMapCellPosition (JR.send _geographicMapCellPositionFactory jm_getAt_2 _index _index2))
                    (when (not (JR.send (JR.get-field f_sensorGeographicMapCellPositionList this) jm_contains_1 _geographicMapCellPosition))
                        (begin
                        (JR.send (JR.get-field f_sensorGeographicMapCellPositionList this) jm_add_1 _geographicMapCellPosition))))
                        (set! _index2 (JR.i32 (- _index2 1))) (jloop))))))
                    (set! _index (JR.i32 (- _index 1))) (jloop))))))))))
    (define/public (jm_getSensorGeographicMapCellPositionList_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_sensorGeographicMapCellPositionList this)))))
    (define/override (jm_select_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_pathAnimation this (JR.get-field f_initPathAnimation this))
        (super jm_select_0))))
    (define/override (jm_deselect_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_pathAnimation this (JR.send (NullAnimationFactory.jm_getFactoryInstance_0) jm_getInstance_1 0))
        (super jm_deselect_0))))
    (define/override (jm_setSelected_1 _selected)
    (let ()
      (let/ec jreturn
        (super jm_setSelected_1 _selected)
        (if _selected
            (begin
            (when (JR.get-field f_debug this)
                (begin
                (JR.set-field! f_rtsLogHelper this (RTSLayerSelectedLogHelper.jm_getInstance_0))))
            (JR.set-field! f_rtsLayer2LogHelper this (RTSLayer2SelectedLogHelper.jm_getInstance_0)))
            (begin
            (when (JR.get-field f_debug this)
                (begin
                (JR.set-field! f_rtsLogHelper this (RTSLayerLogHelper.jm_getInstance_0))))
            (JR.set-field! f_rtsLayer2LogHelper this (RTSLayer2LogHelper.jm_getInstance_0)))))))
    (define/override (jm_setClosestGeographicMapCellHistory_1 _pathsList)
    (let ([_closestIndex JR.null][_shortestDistance JR.null][_currentDistance JR.null][_geographicMapCellPositionBasicArrayList JR.null][_geographicMapCellPosition JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_rtsLogHelper this) jm_setClosestGeographicMapCellHistory_2 this _pathsList)
        (set! _closestIndex (JR.i32 (- 1)))
        (set! _shortestDistance (Integer.jstatic_MAX_VALUE))
        (set! _currentDistance (Integer.jstatic_MAX_VALUE))
        (begin
            (set! _index (JR.i32 (- (JR.send _pathsList jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _geographicMapCellPositionBasicArrayList (JR.send _pathsList jm_get_1 _index))
            (set! _geographicMapCellPosition (JR.send _geographicMapCellPositionBasicArrayList jm_get_1 (JR.i32 (- (JR.send _geographicMapCellPositionBasicArrayList jm_size_0) 1))))
            (set! _currentDistance (JR.send (JR.get-field f_layerDistanceUtil this) jm_getDistanceAt_2 this (JR.send _geographicMapCellPosition jm_getMidPoint_0)))
            (when (< _currentDistance _shortestDistance)
                (begin
                (set! _shortestDistance _currentDistance)
                (set! _closestIndex _index))))
                (set! _index (JR.i32 (- _index 1))) (jloop)))))
        (when (>= _closestIndex 0)
            (begin
            (set! _geographicMapCellPositionBasicArrayList (JR.send _pathsList jm_get_1 _closestIndex))
            (set! _geographicMapCellPosition (JR.send _geographicMapCellPositionBasicArrayList jm_get_1 0))
            (JR.send this jm_teleportTo_1 _geographicMapCellPosition))))))
    (define/override (jm_init_2 _geographicMapCellHistory _geographicMapCellPositionBasicArrayList)
    (let ()
      (let/ec jreturn
        (JR.send _geographicMapCellHistory jm_trackAll_1 _geographicMapCellPositionBasicArrayList))))
    (define/override (jm_onMovement_1 _trackingEvent)
    (let ([_layerInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "onMovement" _e)))])
            (set! _layerInterface (JR.send _trackingEvent jm_getLayerInterface_0))
            (when (not (eq? (vector-ref (JR.send _layerInterface jm_getGroupInterface_0) 0) (vector-ref (JR.send this jm_getGroupInterface_0) 0)))
                (begin
                (JR.send (JR.send (JR.send this jm_getUnitWaypointBehavior_0) jm_getPossibleTargetList_0) jm_add_1 _layerInterface)
                (JR.send _layerInterface jm_onMovementFound_1 (JR.send this jm_getTrackingEvent_0))))))))
    (define/override (jm_onMovementFound_1 _trackingEvent)
    (let ([_layerInterface JR.null])
      (let/ec jreturn
        (set! _layerInterface (JR.send _trackingEvent jm_getLayerInterface_0))
        (when (not (eq? (vector-ref (JR.send _layerInterface jm_getGroupInterface_0) 0) (vector-ref (JR.send this jm_getGroupInterface_0) 0)))
            (begin
            (JR.send (JR.send (JR.send this jm_getUnitWaypointBehavior_0) jm_getPossibleTargetList_0) jm_add_1 _layerInterface))))))
    (define/public (jm_initRangeHack_0)
    (let ([_basicWeaponPart JR.null][_weaponProperties JR.null][_sensorRange JR.null])
      (let/ec jreturn
        (set! _basicWeaponPart (vector-ref (JR.send this jm_getPartInterfaceArray_0) 0))
        (set! _weaponProperties (JR.send _basicWeaponPart jm_getWeaponProperties_0))
        (JR.set-field! f_weaponRange this (JR.send _weaponProperties jm_getRange_0))
        (JR.set-field! f_initRangeAnimation this (AdjustedCircleAnimation.jm_createW_4 (JR.get-field f_weaponRange this) (JR.get-field f_weaponRange this) (JR.send this jm_getWidth_0) (JR.get-field f_GREEN (JR.get-field f_basicColorFactory this))))
        (set! _sensorRange (JR.i32 (* (JR.get-field f_weaponRange this) (UnitLayer.jstatic_SENSOR_RANGE_MULTIPLIER))))
        (JR.set-field! f_initSensorRangeAnimation this (AdjustedCircleAnimation.jm_createW_4 _sensorRange _sensorRange (JR.send this jm_getWidth_0) (JR.get-field f_RED (JR.get-field f_basicColorFactory this))))
        (JR.send (JR.send this jm_getUnitWaypointBehavior_0) jm_initRange_1 (JR.get-field f_weaponRange this))
        (JR.set-field! f_delay (JR.get-field f_fireTimeHelper this) (JR.castIntegral 'INT (JR.send _weaponProperties jm_getReloadTime_0))))))
    (define/override (jm_processBuiltTick_1 _allBinaryLayerManager)
    (let ([_currentFrame JR.null][_size JR.null])
      (let/ec jreturn
        (if (not (JR.send (JR.send this jm_getHealthInterface_0) jm_isAlive_0))
            (begin
            (if (JR.send this jm_isReadyForExplosion_0)
                (begin
                (set! _currentFrame (JR.send (JR.get-field f_destroyAnimationInterface this) jm_getFrame_0))
                (set! _size (JR.i32 (- (JR.send (JR.get-field f_destroyAnimationInterface this) jm_getSize_0) 1)))
                (if (= _currentFrame _size)
                    (begin
                    (when (not (JR.send (JR.send this jm_getHealthInterface_0) jm_isAlive_0))
                        (begin
                        (JR.send this jm_setDestroyed_1 #t))))
                    (begin
                    (JR.send (JR.get-field f_destroyAnimationInterface this) jm_nextFrame_0))))
                (begin
                (JR.send this jm_setAnimationInterface_1 (JR.get-field f_destroyAnimationInterface this))
                (JR.send (SecondaryPlayerQueueFactory.jm_getInstance_0) jm_add_1 (ExplosionBasicSound.jm_getInstance_0))
                (JR.send (JR.get-field f_shakeListener this) jm_onSmallShakeEvent_0)
                (JR.send (JR.get-field f_vibration this) jm_vibrate_3 (JR.get-field f_duration this) 0 0)
                (JR.send this jm_setReadyForExplosion_1 #t))))
            (begin
            (super jm_processBuiltTick_1 _allBinaryLayerManager)))
        (JR.send (JR.get-field f_captionAnimationHelper this) jm_tick_0)
        (JR.send (JR.send this jm_getUnitWaypointBehavior_0) jm_processTick_1 _allBinaryLayerManager))))
    (define/override (jm_teleportTo_1 _geographicMapCellPosition)
    (let ([_point JR.null])
      (let/ec jreturn
        (set! _point (JR.send _geographicMapCellPosition jm_getMidPoint_0))
        (JR.send this jm_setPosition_3 (JR.i32 (- (JR.send _point jm_getX_0) (JR.send this jm_getHalfWidth_0))) (JR.i32 (- (JR.send _point jm_getY_0) (JR.send this jm_getHalfHeight_0))) (JR.get-field f_z this)))))
    (define/override (jm_getCurrentGeographicMapCellPosition_0)
    (let ([_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null][_geographicMapCellPosition JR.null][_raceTrackGeographicMap JR.null])
      (let/ec jreturn
        (set! _geographicMapCompositeInterface (JR.get-field f_allBinaryGameLayerManagerP this))
        (set! _geographicMapInterface (vector-ref (JR.send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
        (set! _geographicMapCellPosition (JR.send _geographicMapInterface jm_getCellPositionAtXY_2 (JR.i32 (+ (JR.get-field f_x this) (JR.send this jm_getHalfWidth_0))) (JR.i32 (+ (JR.get-field f_y this) (JR.send this jm_getHalfHeight_0)))))
        (set! _raceTrackGeographicMap _geographicMapInterface)
        (when (not (JR.send _raceTrackGeographicMap jm_isValid_1 _geographicMapCellPosition))
            (begin
            (raise (JR.newException "Exception" (JR.concat "Position is not really on the map: " (JR.str _geographicMapCellPosition))))))
        (jreturn _geographicMapCellPosition))))
    (define/override (jm_fire_2 _layerManager _gameKeyEvent)
    (let ()
      (let/ec jreturn
        (if (JR.send (JR.get-field f_fireTimeHelper this) jm_isTimeTNT_0)
            (begin
            (JR.send this jm_fireAll_1 _layerManager))
            (begin
            (JR.send this jm_reload_0))))))
    (define/override (jm_left_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_initResourceAnimation this) jm_previousRotation_0)
        (JR.send (JR.get-field f_decalAnimation this) jm_previousRotation_0)
        (JR.send (JR.get-field f_rotationAnimationInterfaceP this) jm_previousRotation_0))))
    (define/override (jm_right_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_initResourceAnimation this) jm_nextRotation_0)
        (JR.send (JR.get-field f_decalAnimation this) jm_nextRotation_0)
        (JR.send (JR.get-field f_rotationAnimationInterfaceP this) jm_nextRotation_0))))
    (define/override (jm_down_0)
    (let ([_velocityProperties JR.null])
      (let/ec jreturn
        (set! _velocityProperties (JR.send (JR.send this jm_getVehicleProperties_0) jm_getVelocityProperties_0))
        (when (not (JR.send _velocityProperties jm_isOverXYMaxForwardVelocity_0))
            (begin
            (JR.send this jm_accelerate_1 (JR.get-field f_decelerationBasicDecimal this)))))))
    (define/override (jm_up_0)
    (let ([_velocityProperties JR.null])
      (let/ec jreturn
        (set! _velocityProperties (JR.send (JR.send this jm_getVehicleProperties_0) jm_getVelocityProperties_0))
        (when (not (JR.send _velocityProperties jm_isOverXYMaxForwardVelocity_0))
            (begin
            (JR.send this jm_accelerate_1 (JR.get-field f_accelerationBasicDecimal this)))))))
    (define/override (jm_initInputProcessors_0)
    (let ()
      (let/ec jreturn
        (vector-set! (JR.get-field f_inputProcessorArray this) (Canvas.jstatic_RIGHT) (SpecialRightGameInputProcessor.jnew_1 this))
        (vector-set! (JR.get-field f_inputProcessorArray this) (Canvas.jstatic_LEFT) (SpecialLeftGameInputProcessor.jnew_1 this))
        (vector-set! (JR.get-field f_inputProcessorArray this) (Canvas.jstatic_KEY_NUM0) (SpecialFireGameInputProcessor.jnew_1 this))
        (vector-set! (JR.get-field f_inputProcessorArray this) (Canvas.jstatic_KEY_POUND) (vector-ref (JR.get-field f_inputProcessorArray this) (Canvas.jstatic_KEY_NUM0)))
        (vector-set! (JR.get-field f_inputProcessorArray this) (Canvas.jstatic_DOWN) (SpecialDownGameInputProcessor.jnew_1 this))
        (vector-set! (JR.get-field f_inputProcessorArray this) (Canvas.jstatic_UP) (SpecialUpGameInputProcessor.jnew_1 this))
        (super jm_initInputProcessors_0))))
    (define/override (jm_processInput_1 _layerManager)
    (let ([_list JR.null][_size JR.null][_anyType JR.null][_key JR.null][_index JR.null])
      (let/ec jreturn
        (set! _list (JR.send this jm_getGameKeyEventList_0))
        (set! _size (JR.send _list jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _anyType (JR.send _list jm_get_1 _index))
            (set! _key (GameKeyEventUtil.jm_getKey_1 _anyType))
            (JR.send (vector-ref (JR.get-field f_inputProcessorArray this) _key) jm_processEvent_2 _layerManager (GameKeyEvent.jstatic_NONE)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send _list jm_clear_0)
        (JR.send this jm_groundFriction_0)
        (JR.send this jm_move_0))))
    (define/public (jm_accelerate_1 _accelerate)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send (JR.send this jm_getVehicleProperties_0) jm_getVelocityProperties_0) jm_addVelocityi_3 (JR.send _accelerate jm_getUnscaled_0) (JR.castIntegral 'INT (JR.send (JR.send (JR.get-field f_rotationAnimationInterfaceP this) jm_getAngleInfoP_0) jm_getAngle_0)) 90))))
    (define/public (jm_fireAll_1 _layerManager)
    (let ([_angleInfo JR.null][_angle JR.null][_salvoInterface JR.null])
      (let/ec jreturn
        (set! _angleInfo (JR.send (JR.get-field f_rotationAnimationInterfaceP this) jm_getAngleInfoP_0))
        (set! _angle (JR.castIntegral 'INT (JR.i32 (+ (JR.send _angleInfo jm_getAngle_0) (JR.get-field f_slightAngle this)))))
        (JR.send (JR.get-field f_hashtable this) jm_put_2 (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 1) (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 (JR.castIntegral 'INT (JR.send (JR.send (AngleFactory.jm_getInstance_0) jm_getAt_1 _angle) jm_getValue_0))))
        (set! _salvoInterface (vector-ref (JR.send this jm_getPartInterfaceArray_0) 0))
        (JR.send _salvoInterface jm_process_3 _layerManager (JR.castIntegral 'SHORT _angle) (JR.castIntegral 'SHORT 90)))))
    (define/override (jm_downgrade_0)
    (let ()
      (let/ec jreturn
        (when (> (JR.send this jm_getLevel_0) 1)
            (begin
            (super jm_downgrade_0))))))
    (define/override (jm_upgrade_0)
    (let ()
      (let/ec jreturn
        (super jm_upgrade_0)
        (JR.send this jm_initRangeHack_0))))
    (define/public (jm_groundFriction_0)
    (let ([_vehicleFrictionProperties JR.null])
      (let/ec jreturn
        (set! _vehicleFrictionProperties (JR.send (JR.send this jm_getVehicleProperties_0) jm_getVehicleFrictionProperties_0))
        (JR.send (JR.send (JR.send this jm_getVehicleProperties_0) jm_getVehicleFrictionProperties_0) jm_friction_2 (JR.send (JR.send this jm_getVehicleProperties_0) jm_getVelocityProperties_0) (JR.send _vehicleFrictionProperties jm_getTireFrictionNominator_0)))))
    (define/override (jm_trackTo_1 _reason)
    (let ([_waypointBehaviorBase JR.null][_nextUnvisitedPathGeographicMapCellPosition JR.null][_point JR.null][_dx JR.null][_dy JR.null])
      (let/ec jreturn
        (set! _waypointBehaviorBase (JR.get-field f_waypointBehaviorBase this))
        (set! _nextUnvisitedPathGeographicMapCellPosition (JR.send _waypointBehaviorBase jm_getNextUnvisitedPathGeographicMapCellPosition_0))
        (set! _point (JR.send _nextUnvisitedPathGeographicMapCellPosition jm_getMidPoint_0))
        (set! _dx (JR.i32 (- (JR.i32 (+ (JR.send this jm_getXP_0) (JR.send this jm_getHalfWidth_0))) (JR.send _point jm_getX_0))))
        (set! _dy (JR.i32 (- (JR.i32 (+ (JR.send this jm_getYP_0) (JR.send this jm_getHalfHeight_0))) (JR.send _point jm_getY_0))))
        (JR.send (JR.get-field f_rtsLogHelper this) jm_trackTo_5 this _nextUnvisitedPathGeographicMapCellPosition _dx _dy _reason)
        (JR.send this jm_trackToDXY_2 _dx _dy))))
    (define/override (jm_trackToDXY_2 _dx _dy)
    (let ([_angleOfTarget JR.null])
      (let/ec jreturn
        (set! _angleOfTarget 0)
        (JR.send this jm_trackToDXYTargetAngle_3 _dx _dy _angleOfTarget))))
    (define/public (jm_turnTo_3 _dx _dy _targetAngle)
    (let ([_waypointBehaviorBase JR.null][_nextUnvisitedPathGeographicMapCellPosition JR.null][_evading JR.null][_angleInfo JR.null][_angle JR.null][_gameKeyEventFactory JR.null][_deltaAngle2 JR.null])
      (let/ec jreturn
        (set! _waypointBehaviorBase (JR.get-field f_waypointBehaviorBase this))
        (set! _nextUnvisitedPathGeographicMapCellPosition (JR.send _waypointBehaviorBase jm_getNextUnvisitedPathGeographicMapCellPosition_0))
        (set! _evading #f)
        (when (eq? (JR.send (JR.send this jm_getUnitWaypointBehavior_0) jm_getSensorAction_0) (JR.get-field f_EVADE (SensorActionFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_rtsLogHelper this) jm_evade_1 this)
            (set! _evading #t)
            (set! _targetAngle (JR.i32 (+ _targetAngle 180)))))
        (set! _angleInfo (JR.send (JR.get-field f_rotationAnimationInterfaceP this) jm_getAngleInfoP_0))
        (set! _angle (JR.send (FrameUtil.jm_getInstance_0) jm_adjustAngleToFrameAngle_1 (JR.i32 (- (JR.send _angleInfo jm_getAngle_0) 270))))
        (JR.send (JR.get-field f_rtsLogHelper this) jm_turnTo_8 this _dx _dy _angleInfo _angle (JR.get-field f_movementAngle this) _evading _targetAngle)
        (set! _gameKeyEventFactory (GameKeyEventFactory.jm_getInstance_0))
        (if (and (= _dx 0) (= _dy 0))
            (begin
            (JR.send (JR.get-field f_rtsLogHelper this) jm_doneMoving_1 this)
            (jreturn #t))
            (if (= (JR.castIntegral 'INT (JR.send (JR.get-field f_movementAngle this) jm_getValue_0)) _angle)
            (begin
            (when (and (> _dx 0) (eq? (JR.get-field f_movementAngle this) (JR.get-field f_LEFT (JR.get-field f_angleFactory this))))
                (begin
                (JR.send (JR.get-field f_rtsLogHelper this) jm_movingLeft_1 this)
                (jreturn #f)))
            (when (and (< _dx 0) (eq? (JR.get-field f_movementAngle this) (JR.get-field f_RIGHT (JR.get-field f_angleFactory this))))
                (begin
                (JR.send (JR.get-field f_rtsLogHelper this) jm_movingRight_1 this)
                (jreturn #f)))
            (when (and (> _dy 0) (eq? (JR.get-field f_movementAngle this) (JR.get-field f_UP (JR.get-field f_angleFactory this))))
                (begin
                (JR.send (JR.get-field f_rtsLogHelper this) jm_movingUp_1 this)
                (jreturn #f)))
            (when (and (< _dy 0) (eq? (JR.get-field f_movementAngle this) (JR.get-field f_DOWN (JR.get-field f_angleFactory this))))
                (begin
                (JR.send (JR.get-field f_rtsLogHelper this) jm_movingDown_1 this)
                (jreturn #f)))
            (JR.send (JR.get-field f_rtsLogHelper this) jm_currentMoveEnded_1 this)
            (if (or (eq? (JR.get-field f_movementAngle this) (JR.get-field f_LEFT (JR.get-field f_angleFactory this))) (eq? (JR.get-field f_movementAngle this) (JR.get-field f_RIGHT (JR.get-field f_angleFactory this))))
                (begin
                (JR.send this jm_handleDeltalY_2 _dx _dy))
                (when (or (eq? (JR.get-field f_movementAngle this) (JR.get-field f_UP (JR.get-field f_angleFactory this))) (eq? (JR.get-field f_movementAngle this) (JR.get-field f_DOWN (JR.get-field f_angleFactory this))))
                (begin
                (JR.send this jm_handleDeltalX_2 _dx _dy))))
            (jreturn #t))
            (begin
            (if (not (eq? _nextUnvisitedPathGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
                (begin
                (when (not (eq? (JR.get-field f_steeringInsideGeographicMapCellPosition this) _nextUnvisitedPathGeographicMapCellPosition))
                    (begin
                    (if (and (> (JR.i32 (abs _dx)) (JR.i32 (abs _dy))) (not (= _dy 0)))
                        (begin
                        (JR.send this jm_handleDeltalY_2 _dx _dy))
                        (if (not (= _dx 0))
                        (begin
                        (JR.send this jm_handleDeltalX_2 _dx _dy))
                        (begin
                        (JR.send this jm_handleDeltalY_2 _dx _dy))))))
                (set! _deltaAngle2 (JR.i32 (- (JR.send (JR.get-field f_movementAngle this) jm_getValue_0) _angle)))
                (if (> _deltaAngle2 0)
                    (begin
                    (JR.send (JR.get-field f_rtsLogHelper this) jm_rotateRight_1 this)
                    (JR.send (JR.send this jm_getGameKeyEventList_0) jm_add_1 (JR.send _gameKeyEventFactory jm_getInstanceForKey_2 this (Canvas.jstatic_RIGHT))))
                    (begin
                    (JR.send (JR.get-field f_rtsLogHelper this) jm_rotateLeft_1 this)
                    (JR.send (JR.send this jm_getGameKeyEventList_0) jm_add_1 (JR.send _gameKeyEventFactory jm_getInstanceForKey_2 this (Canvas.jstatic_LEFT)))))
                (jreturn #t))
                (begin
                (JR.send (JR.get-field f_rtsLogHelper this) jm_noRotation_1 this)))
            (jreturn #f)))))))
    (define/public (jm_handleDeltalX_2 _dx _dy)
    (let ([_waypointBehaviorBase JR.null][_nextUnvisitedPathGeographicMapCellPosition JR.null])
      (let/ec jreturn
        (set! _waypointBehaviorBase (JR.get-field f_waypointBehaviorBase this))
        (set! _nextUnvisitedPathGeographicMapCellPosition (JR.send _waypointBehaviorBase jm_getNextUnvisitedPathGeographicMapCellPosition_0))
        (if (> _dx 0)
            (begin
            (JR.set-field! f_movementAngle this (JR.get-field f_LEFT (JR.get-field f_angleFactory this)))
            (JR.set-field! f_steeringInsideGeographicMapCellPosition this _nextUnvisitedPathGeographicMapCellPosition))
            (begin
            (JR.set-field! f_movementAngle this (JR.get-field f_RIGHT (JR.get-field f_angleFactory this)))
            (JR.set-field! f_steeringInsideGeographicMapCellPosition this _nextUnvisitedPathGeographicMapCellPosition)))
        (JR.send (JR.get-field f_rtsLogHelper this) jm_handle_2 this (JR.get-field f_movementAngle this)))))
    (define/public (jm_handleDeltalY_2 _dx _dy)
    (let ([_waypointBehaviorBase JR.null][_nextUnvisitedPathGeographicMapCellPosition JR.null])
      (let/ec jreturn
        (set! _waypointBehaviorBase (JR.get-field f_waypointBehaviorBase this))
        (set! _nextUnvisitedPathGeographicMapCellPosition (JR.send _waypointBehaviorBase jm_getNextUnvisitedPathGeographicMapCellPosition_0))
        (if (> _dy 0)
            (begin
            (JR.set-field! f_movementAngle this (JR.get-field f_UP (JR.get-field f_angleFactory this)))
            (JR.set-field! f_steeringInsideGeographicMapCellPosition this _nextUnvisitedPathGeographicMapCellPosition))
            (begin
            (JR.set-field! f_movementAngle this (JR.get-field f_DOWN (JR.get-field f_angleFactory this)))
            (JR.set-field! f_steeringInsideGeographicMapCellPosition this _nextUnvisitedPathGeographicMapCellPosition)))
        (JR.send (JR.get-field f_rtsLogHelper this) jm_handle_2 this (JR.get-field f_movementAngle this)))))
    (define/public (jm_trackToDXYTargetAngle_3 _dx _dy _targetAngle)
    (let ([_list JR.null][_steeringVisitor JR.null][_anyType JR.null][_index JR.null])
      (let/ec jreturn
        (set! _list (JR.send (JR.send this jm_getUnitWaypointBehavior_0) jm_getSteeringVisitorList_0))
        (if (> (JR.send _list jm_size_0) 0)
            (begin
            (begin
                (set! _index (JR.i32 (- (JR.send _list jm_size_0) 1)))
                (let/ec jbreak (let jloop () (when (>= _index 0)
                    (let/ec jcontinue
                (set! _steeringVisitor (JR.send _list jm_get_1 _index))
                (set! _anyType (JR.send _steeringVisitor jm_visit_1 this))
                (when (JR.null? _anyType)
                    (begin
                    (JR.send _list jm_removeAt_1 _index))))
                    (set! _index (JR.i32 (- _index 1))) (jloop)))))
            (JR.send this jm_fireOrMove_0))
            (when (not (JR.send this jm_turnTo_3 _dx _dy _targetAngle))
            (begin
            (JR.send this jm_fireOrMove_0)))))))
    (define/public (jm_fireOrMove_0)
    (let ([_gameKeyEventFactory JR.null])
      (let/ec jreturn
        (set! _gameKeyEventFactory (GameKeyEventFactory.jm_getInstance_0))
        (if (JR.send (JR.send this jm_getUnitWaypointBehavior_0) jm_needToMove_0)
            (begin
            (JR.send (JR.get-field f_rtsLayer2LogHelper this) jm_steeringUp_1 this)
            (when (and (JR.get-field f_showMoreCaptionStates this) (not (JR.send (JR.get-field f_captionAnimationHelper this) jm_isShowing_0)))
                (begin
                (JR.send (JR.get-field f_captionAnimationHelper this) jm_update_2 (UnitLayer.jstatic_MOVE) (JR.get-field f_GREEN (JR.get-field f_basicColorFactory this)))))
            (JR.send (JR.send this jm_getGameKeyEventList_0) jm_add_1 (JR.send _gameKeyEventFactory jm_getInstanceForKey_2 this (Canvas.jstatic_UP))))
            (begin
            (JR.send (JR.get-field f_captionAnimationHelper this) jm_update_2 (JR.get-field f_FIRE (CommonPhoneStrings.jm_getInstance_0)) (JR.get-field f_RED (JR.get-field f_basicColorFactory this)))
            (JR.send (JR.get-field f_rtsLayer2LogHelper this) jm_steeringFireOrStop_1 this)
            (JR.send this jm_allStop_0)
            (JR.send (JR.send this jm_getGameKeyEventList_0) jm_add_1 (JR.send _gameKeyEventFactory jm_getInstanceForKey_2 this (Canvas.jstatic_KEY_NUM0)))
            (JR.send (TrackingEventHandler.jm_getInstance_0) jm_fireEvent_1 (JR.send this jm_getTrackingEvent_0)))))))
    (define/override (jm_move_0)
    (let ([_velocityProperties JR.null][_velocityXScaled JR.null][_velocityYScaled JR.null][_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null][_cellPosition JR.null][_allbinaryLayer JR.null][_tiledLayer JR.null][_tiledLayerUtil JR.null][_x JR.null][_y JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "move" _e)))])
            (set! _velocityProperties (JR.send (JR.send this jm_getVehicleProperties_0) jm_getVelocityProperties_0))
            (set! _velocityXScaled (JR.castIntegral 'LONG (JR.send (JR.send _velocityProperties jm_getVelocityXBasicDecimalP_0) jm_getScaled_0)))
            (set! _velocityYScaled (JR.castIntegral 'LONG (JR.send (JR.send _velocityProperties jm_getVelocityYBasicDecimalP_0) jm_getScaled_0)))
            (JR.send (JR.send this jm_getUnitWaypointBehavior_0) jm_move_0)
            (when (or (not (= _velocityXScaled 0)) (not (= _velocityYScaled 0)))
                (begin
                (JR.send (JR.send this jm_getUnitWaypointBehavior_0) jm_setMoving_1 #t)
                (set! _geographicMapCompositeInterface (JR.get-field f_allBinaryGameLayerManagerP this))
                (set! _geographicMapInterface (vector-ref (JR.send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
                (JR.send (JR.get-field f_layerPartialCellPositionsUtil this) jm_getAllDXY_5 _geographicMapInterface this (JR.castIntegral 'INT _velocityXScaled) (JR.castIntegral 'INT _velocityYScaled) (UnitLayer.jm_getPartialpositionlist_0))
                (set! _cellPosition (JR.send (DropCellPositionHistory.jm_getInstance_0) jm_getCellPositionWithDrop_1 (UnitLayer.jm_getPartialpositionlist_0)))
                (if (eq? _cellPosition (JR.get-field f_NONE (JR.get-field f_cellPositionFactory this)))
                    (begin
                    (set! _tiledLayer (JR.send _geographicMapInterface jm_getAllBinaryTiledLayer_0))
                    (set! _tiledLayerUtil (TiledLayerUtil.jm_getInstance_0))
                    (set! _x (JR.i32 (+ (JR.get-field f_x this) (JR.castIntegral 'INT _velocityXScaled))))
                    (set! _y (JR.i32 (+ (JR.get-field f_y this) (JR.castIntegral 'INT _velocityYScaled))))
                    (set! _x (JR.send _tiledLayerUtil jm_keepOnMapX_3 _tiledLayer _x (JR.send this jm_getWidth_0)))
                    (set! _y (JR.send _tiledLayerUtil jm_keepOnMapY_3 _tiledLayer _y (JR.send this jm_getHeight_0)))
                    (JR.send this jm_setPosition_3 _x _y (JR.get-field f_z this)))
                    (begin
                    (set! _allbinaryLayer (JR.send (DropCellPositionHistory.jm_getInstance_0) jm_getLayerInterface_1 _cellPosition))
                    (JR.send (JR.send this jm_getUnitWaypointBehavior_0) jm_setMovingFromStopped_1 #f)
                    (JR.send (JR.send this jm_getUnitWaypointBehavior_0) jm_addBuildingChase_2 _allbinaryLayer _cellPosition)))))
            (if (JR.send (JR.send this jm_getUnitWaypointBehavior_0) jm_isMoving_0)
                (begin
                (JR.send (TrackingEventHandler.jm_getInstance_0) jm_fireEvent_1 (JR.send this jm_getTrackingEvent_0)))
                (begin
                (JR.send (JR.send this jm_getUnitWaypointBehavior_0) jm_setMovingFromStopped_1 #f)))
            (when (and (JR.send (JR.send this jm_getUnitWaypointBehavior_0) jm_isMovingFromStopped_0) (JR.send this jm_isVisible_0))
                (begin
                (JR.send (SecondaryPlayerQueueFactory.jm_getInstance_0) jm_add_1 (JR.get-field f_moveSoundInterface this))))))))
    (define/override (jm_allStop_0)
    (let ([_velocityProperties JR.null])
      (let/ec jreturn
        (set! _velocityProperties (JR.send (JR.send this jm_getVehicleProperties_0) jm_getVelocityProperties_0))
        (JR.send (JR.send _velocityProperties jm_getVelocityXBasicDecimalP_0) jm_setint_1 0)
        (JR.send (JR.send _velocityProperties jm_getVelocityYBasicDecimalP_0) jm_setint_1 0))))
    (define/override (jm_paint_1 _graphics)
    (let ([_viewPosition JR.null][_viewX JR.null][_viewY JR.null])
      (let/ec jreturn
        (when (JR.send this jm_isVisible_0)
            (begin
            (super jm_paint_1 _graphics)
            (set! _viewPosition (JR.send this jm_getViewPosition_0))
            (set! _viewX (JR.send _viewPosition jm_getX_0))
            (set! _viewY (JR.send _viewPosition jm_getY_0))
            (JR.send (JR.get-field f_decalAnimation this) jm_paintXY_3 _graphics _viewX _viewY)
            (JR.send (JR.get-field f_rangeAnimation this) jm_paintXY_3 _graphics _viewX _viewY)
            (JR.send (JR.get-field f_sensorRangeAnimation this) jm_paintXY_3 _graphics _viewX _viewY)
            (JR.send (JR.get-field f_damageFloatersPaintableInterface this) jm_paint_1 _graphics)
            (JR.send (JR.get-field f_healthBar this) jm_paint_1 _graphics)
            (JR.send (JR.get-field f_captionAnimationHelper this) jm_paintXY_3 _graphics _viewX _viewY)
            (JR.send (JR.get-field f_pathAnimation this) jm_paintXY_3 _graphics _viewX _viewY)
            (JR.send (JR.get-field f_resourceAnimation this) jm_paintXY_3 _graphics _viewX _viewY))))))
    (define/public (jm_onBuildingEvent_1 _event)
    (let ([_buildingLayer JR.null])
      (let/ec jreturn
        (set! _buildingLayer (JR.send _event jm_getRtsLayer_0))
        (JR.send (JR.send this jm_getUnitWaypointBehavior_0) jm_moveAwayFromBuilding_1 _buildingLayer))))
    (define/public (jm_getVehicleProperties_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_vehicleProperties this)))))
    (define/override (jm_damage_2 _damage _damageType)
    (let ()
      (let/ec jreturn
        (super jm_damage_2 _damage _damageType)
        (JR.send (JR.get-field f_damageFloaters this) jm_add_1 _damage)
        (when (> _damage 0)
            (begin
            (JR.send (JR.send this jm_getHealthInterface_0) jm_damage_1 _damage))))))
    (define/override (jm_getDamage_1 _damageType)
    (let ()
      (let/ec jreturn
        (jreturn 0))))
    (define/override (jm_setDestroyed_1 _destroyed)
    (let ([_damage JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "setDestroyed")
        (super jm_setDestroyed_1 _destroyed)
        (when (JR.send this jm_isDestroyed_0)
            (begin
            (JR.send (WaypointEventHandlerFactory.jm_getInstance_1 (vector-ref (JR.send this jm_getGroupInterface_0) 0)) jm_removeListener_1 (JR.send this jm_getUnitWaypointBehavior_0))
            (JR.send (TrackingEventHandler.jm_getInstance_0) jm_removeListener_1 this)
            (JR.send (BuildingEventHandler.jm_getInstance_0) jm_removeListener_1 this)
            (when (not (JR.send (JR.send this jm_getHealthInterface_0) jm_isAlive_0))
                (begin
                (set! _damage (JR.send (JR.send this jm_getHealthInterface_0) jm_getMaxHealth_0))
                (when (> _damage 10)
                    (begin
                    (JR.send (SecondaryPlayerQueueFactory.jm_getInstance_0) jm_add_1 (ExplosionBasicSound.jm_getInstance_0))
                    (if (< _damage 100)
                        (begin
                        (JR.send (JR.get-field f_shakeListener this) jm_onSmallShakeEvent_0)
                        (JR.send (JR.get-field f_vibration this) jm_vibrate_3 (JR.get-field f_duration this) 0 0))
                        (if (< _damage 1000)
                        (begin
                        (JR.send (JR.get-field f_shakeListener this) jm_onMediumShakeEvent_0)
                        (JR.send (JR.get-field f_vibration this) jm_vibrate_3 (JR.i32 (* (JR.get-field f_duration this) 2)) 0 0))
                        (when (< _damage 3000)
                        (begin
                        (JR.send (JR.get-field f_shakeListener this) jm_onLargeShakeEvent_0)
                        (JR.send (JR.get-field f_vibration this) jm_vibrate_3 (JR.i32 (* (JR.get-field f_duration this) 4)) 0 0))))))))))))))
    (define/public (jm_getLoad_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_resourceLoad this)))))
    (define/public (jm_clearResourceAnimation_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_resourceAnimation this (JR.send (NullIndexedAnimationFactory.jm_getFactoryInstance_0) jm_getInstance_1 0)))))
    (define/override (jm_setLoad_1 _resource)
    (let ()
      (let/ec jreturn
        (if (> _resource 0)
            (begin
            (JR.set-field! f_resourceAnimation this (JR.get-field f_initResourceAnimation this)))
            (begin
            (JR.send this jm_clearResourceAnimation_0)))
        (JR.set-field! f_resourceLoad this _resource))))
    (define/public (jm_addLoad_1 _resource)
    (let ()
      (let/ec jreturn
        (JR.update! (JR.get-field f_resourceLoad this) jold (JR.i32 (+ jold _resource))))))
    (define/override (jm_handleCost_1 _ownerLayer)
    (let ()
      (let/ec jreturn
        (when (> (JR.send this jm_getLoad_0) 0)
            (begin
            (JR.send (JR.get-field f_CAPITAL_EVENT this) jm_setValue_1 (JR.send this jm_getLoad_0))
            (JR.send (CapitalEventHandlerFactory.jm_getInstance_1 (vector-ref (JR.send _ownerLayer jm_getGroupInterface_0) 0)) jm_fireEvent_1 (JR.get-field f_CAPITAL_EVENT this))
            (JR.send this jm_setLoad_1 0))))))
    (define/override (jm_createHudPaintable_0)
    (let ([_rtsLayerHudPaintable JR.null])
      (let/ec jreturn
        (set! _rtsLayerHudPaintable (RTSLayerHudPaintable.jm_getInstance_0))
        (JR.send _rtsLayerHudPaintable jm_setBasicColorP_1 (JR.send (JR.get-field f_allBinaryGameLayerManagerP this) jm_getForegroundBasicColor_0))
        (JR.send _rtsLayerHudPaintable jm_setRtsLayer_1 this)
        (jreturn _rtsLayerHudPaintable))))
    (define/override (jm_getHudPaintable_0)
    (let ([_rtsLayerHudPaintable JR.null])
      (let/ec jreturn
        (set! _rtsLayerHudPaintable (RTSLayerHudPaintable.jm_getInstance_0))
        (jreturn _rtsLayerHudPaintable))))
    (define/override (jm_getType_0)
    (let ()
      (let/ec jreturn
        (jreturn 1))))
    (define/public (jm_getUnitWaypointBehavior_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getWaypointBehavior_0)))))
    (define/override (jm_getTrackingEvent_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_trackingEvent this)))))
    (define/override (jm_getCaptionAnimationHelper_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_captionAnimationHelper this)))))
    (define/override (jm_isSelfUpgradeable_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_getMaxResourceLoad_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_maxResourceLoad this)))))))
(define (UnitLayer.jclassValue) UnitLayer%)
(JR.registerType "UnitLayer" UnitLayer%)

(JR.registerClass! UnitLayer% AdvancedRTSGameLayer% #f)

(define UnitLayer.jcell_partialPositionList 'jnone)
(define (UnitLayer.jstatic_partialPositionList)
  (JR.clinitChain AdvancedRTSGameLayer%)
  (when (eq? UnitLayer.jcell_partialPositionList 'jnone) (set! UnitLayer.jcell_partialPositionList (BasicArrayListS.jnew_1 4)))
  UnitLayer.jcell_partialPositionList)
(define (UnitLayer.jsetstatic_partialPositionList value)
  (JR.clinitChain AdvancedRTSGameLayer%) (set! UnitLayer.jcell_partialPositionList value))

(define UnitLayer.jcell_SENSOR_RANGE_MULTIPLIER 'jnone)
(define (UnitLayer.jstatic_SENSOR_RANGE_MULTIPLIER)
  (when (eq? UnitLayer.jcell_SENSOR_RANGE_MULTIPLIER 'jnone) (set! UnitLayer.jcell_SENSOR_RANGE_MULTIPLIER 6))
  UnitLayer.jcell_SENSOR_RANGE_MULTIPLIER)
(define (UnitLayer.jsetstatic_SENSOR_RANGE_MULTIPLIER value)
  (JR.clinitChain AdvancedRTSGameLayer%) (set! UnitLayer.jcell_SENSOR_RANGE_MULTIPLIER value))

(define UnitLayer.jcell_MOVE 'jnone)
(define (UnitLayer.jstatic_MOVE)
  (when (eq? UnitLayer.jcell_MOVE 'jnone) (set! UnitLayer.jcell_MOVE "Moving"))
  UnitLayer.jcell_MOVE)
(define (UnitLayer.jsetstatic_MOVE value)
  (JR.clinitChain AdvancedRTSGameLayer%) (set! UnitLayer.jcell_MOVE value))

(define (UnitLayer.jinit_25 this _remoteInfo _parentLayer _advancedRTSProperties _groupInterface _rootName _name _vehicleProperties _healthInterface _maxResourceLoad _moveSoundInterface _waypointLayerInterfaceFactoryInterface _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _decalAnimationInterfaceFactoryInterface _resourceAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _direction _x _y _z _viewPosition)
  (AdvancedRTSGameLayer.jinit_18 this _remoteInfo _parentLayer _advancedRTSProperties _groupInterface _rootName _name _healthInterface (WaypointRTSFormInput.jnew_2 _groupInterface #t) _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y _viewPosition)
    (set-field! f_basicColorFactory this (BasicColorFactory.jm_getInstance_0))
    (set-field! f_groupCommonFactory this (GroupCommonFactory.jm_getInstance_0))
    (set-field! f_layerPartialCellPositionsUtil this (LayerPartialCellPositionsUtil.jm_getInstance_0))
    (set-field! f_layerDistanceUtil this (LayerDistanceUtil.jm_getInstance_0))
    (set-field! f_angleFactory this (AngleFactory.jm_getInstance_0))
    (set-field! f_cellPositionFactory this (CellPositionFactory.jm_getInstance_0))
    
    
    (set-field! f_accelerationBasicDecimal this (BasicDecimal.jnew_1 1600))
    (set-field! f_decelerationBasicDecimal this (BasicDecimal.jnew_1 (JR.i32 (- 1000))))
    
    
    
    
    
    
    (set-field! f_resourceAnimation this (JR.send (NullIndexedAnimationFactory.jm_getFactoryInstance_0) jm_getInstance_1 0))
    
    (set-field! f_pathAnimation this (JR.send (NullAnimationFactory.jm_getFactoryInstance_0) jm_getInstance_1 0))
    (set-field! f_captionAnimationHelper this (CaptionAnimationHelper.jnew_5 (JR.send (JR.send (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) jm_get_1 (JR.get-field f_RESOURCE (LayerCaptionResources.jm_getInstance_0))) jm_getInstance_1 0) (JR.i32 (- 23)) (JR.i32 (- 25)) 6 0))
    
    
    (set-field! f_resourceLoad this 0)
    
    (set-field! f_rtsLogHelper this (RTSLayerLogHelper.jm_getInstance_0))
    
    (set-field! f_movementAngle this (JR.get-field f_NOT_ANGLE (JR.get-field f_angleFactory this)))
    (set-field! f_steeringInsideGeographicMapCellPosition this (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (set-field! f_sensorGeographicMapCellPositionList this (BasicArrayListD.jnew_0))
    (set-field! f_CAPITAL_EVENT this (CapitalEvent.jnew_1 this))
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setCollidableInferface_1 (CollidableUnitBehavior.jnew_1 #t))
        (JR.set-field! f_waypointLayerInterfaceFactoryInterface this _waypointLayerInterfaceFactoryInterface)
        (JR.set-field! f_maxResourceLoad this (JR.i16 (JR.toIntegral _maxResourceLoad)))
        (JR.set-field! f_moveSoundInterface this _moveSoundInterface)
        (if (JR.send (Features.jm_getInstance_0) jm_isFeature_1 (JR.get-field f_DAMAGE_FLOATERS (GameFeatureFactory.jm_getInstance_0)))
            (begin
            (JR.set-field! f_damageFloaters this (PtsDamageFloaters.jnew_1 this))
            (JR.set-field! f_damageFloatersPaintableInterface this (JR.get-field f_damageFloaters this)))
            (begin
            (JR.set-field! f_damageFloatersPaintableInterface this (NullPaintable.jm_getInstance_0))
            (JR.set-field! f_damageFloaters this (DamageFloaters.jnew_0))))
        (if (JR.send (Features.jm_getInstance_0) jm_isFeature_1 (JR.get-field f_HEALTH_BARS (GameFeatureFactory.jm_getInstance_0)))
            (begin
            (JR.set-field! f_healthBar this (HealthBar.jnew_4 this (JR.send this jm_getHealthInterface_0) (HealthBarTwodAnimation.jnew_2 this (JR.get-field f_BOTTOMLEFT (BasicHudFactory.jm_getInstance_0))) (JR.i32 (- 1)))))
            (begin
            (JR.set-field! f_healthBar this (NullPaintable.jm_getInstance_0))))
        (JR.set-field! f_decalAnimation this (JR.send _decalAnimationInterfaceFactoryInterface jm_getInstance_1 0))
        (JR.set-field! f_initResourceAnimation this (JR.send _resourceAnimationInterfaceFactoryInterface jm_getInstance_1 0))
        (JR.send (JR.get-field f_initResourceAnimation this) jm_setFrameByDirection_1 _direction)
        (JR.send (JR.get-field f_decalAnimation this) jm_setFrameByDirection_1 _direction)
        (JR.set-field! f_rotationAnimationInterfaceP this (JR.get-field f_indexedButShouldBeRotationAnimationInterface this))
        (JR.send (JR.get-field f_rotationAnimationInterfaceP this) jm_setFrameByDirection_1 _direction)
        (JR.send this jm_setMaxLevel_1 12)
        (JR.set-field! f_vehicleProperties this _vehicleProperties)
        (JR.set-field! f_trackingEvent this (TrackingEvent.jnew_1 this))
        (JR.set-field! f_initPathAnimation this (PathAnimation.jnew_2 this (LinePathRelativeAnimation.jm_getInstance_0))))))
(define (UnitLayer.jnew_25 _remoteInfo _parentLayer _advancedRTSProperties _groupInterface _rootName _name _vehicleProperties _healthInterface _maxResourceLoad _moveSoundInterface _waypointLayerInterfaceFactoryInterface _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _decalAnimationInterfaceFactoryInterface _resourceAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _direction _x _y _z _viewPosition)
  (JR.clinitChain AdvancedRTSGameLayer%)
  (define this (new UnitLayer% [jclass "UnitLayer"]))
  (UnitLayer.jinit_25 this _remoteInfo _parentLayer _advancedRTSProperties _groupInterface _rootName _name _vehicleProperties _healthInterface _maxResourceLoad _moveSoundInterface _waypointLayerInterfaceFactoryInterface _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _decalAnimationInterfaceFactoryInterface _resourceAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _direction _x _y _z _viewPosition)
  this)

(define (UnitLayer.jm_getStaticType_0)
  (JR.clinitChain AdvancedRTSGameLayer%)
    (let ()
      (let/ec jreturn
        (jreturn 1))))

(define (UnitLayer.jm_getPartialpositionlist_0)
  (JR.clinitChain AdvancedRTSGameLayer%)
    (let ()
      (let/ec jreturn
        (jreturn (UnitLayer.jstatic_partialPositionList)))))



