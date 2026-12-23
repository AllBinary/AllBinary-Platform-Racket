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
;; package org.allbinary.game.layer.building

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/layer/AdvancedRTSGameLayer.rkt"
  "../../../../../org/allbinary/animation/RotationAnimationInterfaceCompositeInterface.rkt"
  "../../../../../org/allbinary/game/tracking/TrackingEventListenerInterface.rkt")
(lazy-require ["../../../../../org/allbinary/ag/weapon/media/audio/ExplosionBasicSound.rkt" (ExplosionBasicSound.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/animation/NullAnimationFactory.rkt" (NullAnimationFactory.jm_getFactoryInstance_0)])
(lazy-require ["../../../../../org/allbinary/animation/NullIndexedAnimationFactory.rkt" (NullIndexedAnimationFactory.jm_getFactoryInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/identification/GroupFactory.rkt" (GroupFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/input/form/NullRTSFormInputFactory.rkt" (NullRTSFormInputFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/input/form/VisibleCellPositionsSingleton.rkt" (VisibleCellPositionsSingleton.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/AdvancedRTSProperties.rkt" (AdvancedRTSProperties.jm_createPropertiesSimulated_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/CollidableRTSBehavior.rkt" (CollidableRTSBehavior.jnew_1)])
(lazy-require ["../../../../../org/allbinary/game/layer/RTSLayerUtil.rkt" (RTSLayerUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/waypoint/Waypoint.rkt" (Waypoint.jnew_2)])
(lazy-require ["../../../../../org/allbinary/game/view/TileLayerPositionIntoViewPosition.rkt" (TileLayerPositionIntoViewPosition.jnew_0)])
(lazy-require ["../../../../../org/allbinary/graphics/RectangleFactory.rkt" (RectangleFactory.jstatic_SINGLETON)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/direction/DirectionFactory.rkt" (DirectionFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/health/Health.rkt" (Health.jstatic_NULL_HEALTH)])
(lazy-require ["../../../../../org/allbinary/game/layer/NullPathFindingLayer.rkt" (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER)])
(lazy-require ["../../../../../org/allbinary/game/tracking/TrackingEventHandler.rkt" (TrackingEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/audio/SecondaryPlayerQueueFactory.rkt" (SecondaryPlayerQueueFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/audio/SelectSound.rkt" (SelectSound.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/graphics/geography/map/GeographicMapDirectionUtil.rkt" (GeographicMapDirectionUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory.rkt" (DropCellPositionHistory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListS.rkt" (BasicArrayListS.jnew_1)])
(lazy-require ["../../../../../org/allbinary/game/multiplayer/layer/RemoteInfo.rkt" (RemoteInfo.jstatic_REMOTE_INFO)])
(lazy-require ["./SimulatedBuildingPropertiesFactory.rkt" (SimulatedBuildingPropertiesFactory.jm_getInstance_0)])
(lazy-require ["./BuildingInfoHudPaintable.rkt" (BuildingInfoHudPaintable.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/layer/AdvancedRTSGameLayer.rkt"))
(provide (all-from-out "../../../../../org/allbinary/animation/RotationAnimationInterfaceCompositeInterface.rkt"))
(provide (all-from-out "../../../../../org/allbinary/game/tracking/TrackingEventListenerInterface.rkt"))

(define BuildingLayer%
  (class AdvancedRTSGameLayer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.building.BuildingLayer")
    (field [f_buildingLevelCost 0])
    (field [f_productivity 0])
    (field [f_efficiency 0])
    (field [f_efficiencyPerLevel 0])
    (field [f_trackingEvent JR.null])
    (field [f_damageFloaters JR.null])
    (field [f_damageFloatersPaintableInterface JR.null])
    (field [f_healthBar JR.null])
    (field [f_pathsHashtable JR.null])
    (field [f_local #f])
    (field [f_timeDelayHelper JR.null])
    (define/override (jm_initVisibility_1 _rtsPlayerLayerInterface)
    (let ([_advancedRTSPlayerLayerInterface JR.null])
      (let/ec jreturn
        (set! _advancedRTSPlayerLayerInterface _rtsPlayerLayerInterface)
        (if (JR.send _advancedRTSPlayerLayerInterface jm_isLocalPlayer_0)
            (begin
            (JR.set-field! f_local this #t)
            (JR.send this jm_addVisibility_0))
            (begin
            (JR.set-field! f_local this #f)))
        (super jm_initVisibility_1 _rtsPlayerLayerInterface))))
    (define/override (jm_construct_1 _rtsPlayerLayerInterface)
    (let ()
      (let/ec jreturn
        (super jm_construct_1 _rtsPlayerLayerInterface)
        (JR.send (TrackingEventHandler.jm_getInstance_0) jm_addListenerInterface_1 this))))
    (define/override (jm_onMovement_1 _trackingEvent)
    (let ([_layerInterface JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "onMovement" _e)))])
            (set! _layerInterface (JR.send _trackingEvent jm_getLayerInterface_0))
            (when (not (eq? (vector-ref (JR.send _layerInterface jm_getGroupInterface_0) 0) (vector-ref (JR.send this jm_getGroupInterface_0) 0)))
                (begin
                (JR.send _layerInterface jm_onMovementFound_1 (JR.get-field f_trackingEvent this))))))))
    (define/override (jm_processBuiltTick_1 _allBinaryLayerManager)
    (let ([_currentFrame JR.null][_size JR.null])
      (let/ec jreturn
        (when (JR.send (JR.send this jm_getHealthInterface_0) jm_isDamaged_0)
            (begin
            (JR.send this jm_setAnimationInterface_1 (JR.get-field f_destroyAnimationInterface this))))
        (if (not (JR.send (JR.send this jm_getHealthInterface_0) jm_isAlive_0))
            (begin
            (if (JR.send this jm_isReadyForExplosion_0)
                (begin
                (set! _currentFrame (JR.send (JR.get-field f_destroyAnimationInterface this) jm_getFrame_0))
                (set! _size (JR.i32 (- (JR.send (JR.get-field f_destroyAnimationInterface this) jm_getSize_0) 1)))
                (if (and (= _currentFrame _size) (not (JR.send (JR.get-field f_timeDelayHelper this) jm_isTimeTNT_0)))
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
                (JR.send (JR.get-field f_timeDelayHelper this) jm_setStartTimeTNT_0)
                (JR.send this jm_setReadyForExplosion_1 #t))))
            (begin
            (super jm_processBuiltTick_1 _allBinaryLayerManager)))
        (JR.send (JR.get-field f_indexedButShouldBeRotationAnimationInterface this) jm_nextFrame_0))))
    (define/public (jm_calculateEfficiency_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_efficiencyPerLevel this)))))
    (define/override (jm_getCost_0)
    (let ([_total JR.null])
      (let/ec jreturn
        (set! _total (JR.send (RTSLayerUtil.jm_getInstance_0) jm_getCostExponential_1 (JR.castIntegral 'LONG (JR.i32 (* (JR.send this jm_getLevel_0) (JR.send this jm_getBuildingLevelCost_0))))))
        (jreturn (JR.castIntegral 'INT _total)))))
    (define/override (jm_getDowngradeCost_0)
    (let ([_downgradeCost JR.null])
      (let/ec jreturn
        (set! _downgradeCost (JR.send (RTSLayerUtil.jm_getInstance_0) jm_getCostExponential_1 (JR.castIntegral 'LONG (JR.i32 (* (JR.i32 (- (JR.send this jm_getLevel_0) 1)) (JR.send this jm_getBuildingLevelCost_0))))))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Cost: " (JR.str _downgradeCost)) this "getDowngradeCost")
        (jreturn (JR.idiv (JR.i32 (* (JR.castIntegral 'INT _downgradeCost) 9)) 10)))))
    (define/override (jm_getUpgradeCost_0)
    (let ([_upgradeCost JR.null])
      (let/ec jreturn
        (set! _upgradeCost (JR.send (RTSLayerUtil.jm_getInstance_0) jm_getCostExponential_1 (JR.castIntegral 'LONG (JR.i32 (* (JR.i32 (+ (JR.send this jm_getLevel_0) 1)) (JR.send this jm_getBuildingLevelCost_0))))))
        (jreturn (JR.castIntegral 'INT _upgradeCost)))))
    (define/override (jm_downgrade_0)
    (let ()
      (let/ec jreturn
        (super jm_downgrade_0)
        (JR.send this jm_setProductivity_1 (JR.i32 (- (JR.send this jm_getProductivity_0) 1)))
        (JR.send this jm_setEfficiency_1 (JR.i32 (- (JR.send this jm_getEfficiency_0) (JR.send this jm_calculateEfficiency_0))))
        (JR.send (JR.send this jm_getHealthInterface_0) jm_setMaxHealth_1 (JR.i32 (- (JR.send (JR.send this jm_getHealthInterface_0) jm_getMaxHealth_0) (JR.i32 (* (JR.i32 (+ (JR.send this jm_getLevel_0) 1)) 100))))))))
    (define/override (jm_upgrade_0)
    (let ()
      (let/ec jreturn
        (super jm_upgrade_0)
        (JR.send this jm_setProductivity_1 (JR.i32 (+ (JR.send this jm_getProductivity_0) 1)))
        (JR.send this jm_setEfficiency_1 (JR.i32 (+ (JR.send this jm_getEfficiency_0) (JR.send this jm_calculateEfficiency_0))))
        (JR.send (JR.send this jm_getHealthInterface_0) jm_setMaxHealth_1 (JR.i32 (+ (JR.send (JR.send this jm_getHealthInterface_0) jm_getMaxHealth_0) (JR.i32 (* (JR.send this jm_getLevel_0) 100))))))))
    (define/public (jm_getBuildingLevelCost_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_buildingLevelCost this)))))
    (define/public (jm_setBuildingLevelCost_1 _buildingLevelCost)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_buildingLevelCost this _buildingLevelCost))))
    (define/public (jm_getProductivity_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_productivity this)))))
    (define/public (jm_setProductivity_1 _productivity)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_productivity this _productivity))))
    (define/public (jm_getEfficiency_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_efficiency this)))))
    (define/public (jm_setEfficiency_1 _efficiency)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_efficiency this _efficiency))))
    (define/public (jm_generateMoveOutOfBuildAreaPaths_0)
    (let ([_occupyList JR.null][_surroundList JR.null][_NO_DIRECTION JR.null][_geographicMapDirectionUtil JR.null][_pathsList JR.null][_occupyGeographicMapCellPosition JR.null][_surroundGeographicMapCellPosition JR.null][_list JR.null][_index JR.null][_index2 JR.null])
      (let/ec jreturn
        (set! _occupyList (JR.send (JR.get-field f_geographicMapCellPositionAreaBase this) jm_getOccupyingGeographicMapCellPositionList_0))
        (set! _surroundList (JR.send (JR.get-field f_geographicMapCellPositionAreaBase this) jm_getSurroundingGeographicMapCellPositionList_0))
        (set! _NO_DIRECTION (JR.get-field f_NO_DIRECTION (DirectionFactory.jm_getInstance_0)))
        (set! _geographicMapDirectionUtil (GeographicMapDirectionUtil.jm_getInstance_0))
        (set! _pathsList JR.null)
        (set! _occupyGeographicMapCellPosition JR.null)
        (set! _surroundGeographicMapCellPosition JR.null)
        (set! _list JR.null)
        (begin
            (set! _index2 (JR.i32 (- (JR.send _occupyList jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index2 0)
                (let/ec jcontinue
            (set! _pathsList (BasicArrayListD.jnew_0))
            (set! _occupyGeographicMapCellPosition (JR.send _occupyList jm_get_1 _index2))
            (begin
                (set! _index (JR.i32 (- (JR.send _surroundList jm_size_0) 1)))
                (let/ec jbreak (let jloop () (when (>= _index 0)
                    (let/ec jcontinue
                (set! _surroundGeographicMapCellPosition (JR.send _surroundList jm_get_1 _index))
                (when (not (eq? (JR.send _geographicMapDirectionUtil jm_getEightDirectionFromCellPositionToAdjacentCellPosition_2 _surroundGeographicMapCellPosition _occupyGeographicMapCellPosition) _NO_DIRECTION))
                    (begin
                    (set! _list (BasicArrayListS.jnew_1 1))
                    (JR.send _list jm_add_1 _surroundGeographicMapCellPosition)
                    (JR.send _pathsList jm_add_1 _list))))
                    (set! _index (JR.i32 (- _index 1))) (jloop)))))
            (JR.send (JR.get-field f_pathsHashtable this) jm_put_2 _occupyGeographicMapCellPosition _pathsList))
                (set! _index2 (JR.i32 (- _index2 1))) (jloop))))))))
    (define/override (jm_getMoveOutOfBuildAreaPath_1 _geographicMapCellPosition)
    (let ([_pathsList JR.null])
      (let/ec jreturn
        (set! _pathsList (JR.send (JR.get-field f_pathsHashtable this) jm_get_1 _geographicMapCellPosition))
        (jreturn _pathsList))))
    (define/override (jm_getEndGeographicMapCellPositionList_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_geographicMapCellPositionAreaBase this) jm_getSurroundingGeographicMapCellPositionList_0)))))
    (define/override (jm_shouldHandleStartSameAsEnd_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (when (JR.send this jm_isVisible_0)
            (begin
            (super jm_paint_1 _graphics)
            (JR.send (JR.get-field f_damageFloatersPaintableInterface this) jm_paint_1 _graphics)
            (JR.send (JR.get-field f_healthBar this) jm_paint_1 _graphics))))))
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
    (define/public (jm_addVisibility_0)
    (let ([_geographicMapCellPositionArea JR.null][_occupyList JR.null][_surroundList JR.null])
      (let/ec jreturn
        (set! _geographicMapCellPositionArea (JR.get-field f_geographicMapCellPositionAreaBase this))
        (set! _occupyList (JR.send _geographicMapCellPositionArea jm_getOccupyingGeographicMapCellPositionList_0))
        (JR.send (VisibleCellPositionsSingleton.jm_getInstance_0) jm_addStationaryCellPositions_1 _occupyList)
        (set! _surroundList (JR.send _geographicMapCellPositionArea jm_getSurroundingGeographicMapCellPositionList_0))
        (JR.send (VisibleCellPositionsSingleton.jm_getInstance_0) jm_addStationaryCellPositions_1 _surroundList))))
    (define/public (jm_removeVisibility_0)
    (let ([_occupyList JR.null][_surroundList JR.null])
      (let/ec jreturn
        (set! _occupyList (JR.send (JR.get-field f_geographicMapCellPositionAreaBase this) jm_getOccupyingGeographicMapCellPositionList_0))
        (JR.send (VisibleCellPositionsSingleton.jm_getInstance_0) jm_removeStationaryCellPositions_1 _occupyList)
        (set! _surroundList (JR.send (JR.get-field f_geographicMapCellPositionAreaBase this) jm_getSurroundingGeographicMapCellPositionList_0))
        (JR.send (VisibleCellPositionsSingleton.jm_getInstance_0) jm_removeStationaryCellPositions_1 _surroundList))))
    (define/override (jm_setDestroyed_1 _destroyed)
    (let ([_damage JR.null])
      (let/ec jreturn
        (super jm_setDestroyed_1 _destroyed)
        (when (JR.send this jm_isDestroyed_0)
            (begin
            (JR.send (DropCellPositionHistory.jm_getInstance_0) jm_removeAll_1 this)
            (JR.send (TrackingEventHandler.jm_getInstance_0) jm_removeListener_1 this)
            (when (JR.get-field f_local this)
                (begin
                (JR.send this jm_removeVisibility_0)))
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
    (define/override (jm_createHudPaintable_0)
    (let ([_buildingInfoHudPaintable JR.null])
      (let/ec jreturn
        (set! _buildingInfoHudPaintable (BuildingInfoHudPaintable.jm_getInstance_0))
        (JR.send _buildingInfoHudPaintable jm_setBasicColorP_1 (JR.send (JR.get-field f_allBinaryGameLayerManagerP this) jm_getForegroundBasicColor_0))
        (JR.send _buildingInfoHudPaintable jm_setRtsLayer_1 this)
        (jreturn _buildingInfoHudPaintable))))
    (define/override (jm_getHudPaintable_0)
    (let ([_buildingInfoHudPaintable JR.null])
      (let/ec jreturn
        (set! _buildingInfoHudPaintable (BuildingInfoHudPaintable.jm_getInstance_0))
        (jreturn _buildingInfoHudPaintable))))
    (define/override (jm_getType_0)
    (let ()
      (let/ec jreturn
        (jreturn (BuildingLayer.jm_getStaticType_0)))))
    (define/override (jm_getRotationAnimationInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getRotationAnimationInterface_0)))))
    (define/override (jm_setFrame_1 _index)
    (let ()
      (let/ec jreturn
        (super jm_setFrame_1 _index))))))
(define (BuildingLayer.jclassValue) BuildingLayer%)
(JR.registerType "BuildingLayer" BuildingLayer%)

(JR.registerClass! BuildingLayer% AdvancedRTSGameLayer% #f)

(define (BuildingLayer.jinit_17 this _remoteInfo _buildingPropertiesFactory _advancedRTSProperties _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y)
  (AdvancedRTSGameLayer.jinit_18 this _remoteInfo (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER) _advancedRTSProperties _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y (TileLayerPositionIntoViewPosition.jnew_0))
    
    
    
    
    
    
    
    
    
    
    (set-field! f_timeDelayHelper this (TimeDelayHelper.jnew_1 3000))
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setCollidableInferface_1 (CollidableRTSBehavior.jnew_1 #t))
        (JR.send (JR.send this jm_getWaypointBehavior_0) jm_setWaypoint_1 (Waypoint.jnew_2 this (SelectSound.jm_getInstance_0)))
        (JR.set-field! f_damageFloaters this (JR.send _buildingPropertiesFactory jm_getDamageFloaters_1 this))
        (JR.set-field! f_damageFloatersPaintableInterface this (JR.get-field f_damageFloatersPaintableInterface _buildingPropertiesFactory))
        (JR.set-field! f_healthBar this (JR.send _buildingPropertiesFactory jm_getHealthBar_1 this))
        (JR.set-field! f_pathsHashtable this (JR.send _buildingPropertiesFactory jm_getHashtable_0))
        (JR.send this jm_setMaxLevel_1 30)
        (JR.send this jm_setProductivity_1 1)
        (JR.send this jm_setEfficiency_1 (JR.send this jm_calculateEfficiency_0))
        (JR.set-field! f_efficiencyPerLevel this (JR.send _buildingPropertiesFactory jm_getEfficiencyPerLevel_1 this))
        (JR.set-field! f_efficiency this (JR.get-field f_efficiencyPerLevel this))
        (JR.send this jm_generateMoveOutOfBuildAreaPaths_0)
        (JR.set-field! f_trackingEvent this (JR.send _buildingPropertiesFactory jm_getTrackingEvent_1 this)))))
(define (BuildingLayer.jnew_17 _remoteInfo _buildingPropertiesFactory _advancedRTSProperties _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y)
  (JR.clinitChain AdvancedRTSGameLayer%)
  (define this (new BuildingLayer% [jclass "BuildingLayer"]))
  (BuildingLayer.jinit_17 this _remoteInfo _buildingPropertiesFactory _advancedRTSProperties _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y)
  this)

(define (BuildingLayer.jm_createSimulated_0)
  (JR.clinitChain AdvancedRTSGameLayer%)
    (let ([_nullAnimationInterfaceFactoryInterface JR.null][_nullIndexedAnimationInterfaceFactoryInterface JR.null])
      (let/ec jreturn
        (set! _nullAnimationInterfaceFactoryInterface (NullAnimationFactory.jm_getFactoryInstance_0))
        (set! _nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory.jm_getFactoryInstance_0))
        (jreturn (BuildingLayer.jnew_17 (RemoteInfo.jstatic_REMOTE_INFO) (SimulatedBuildingPropertiesFactory.jm_getInstance_0) (AdvancedRTSProperties.jm_createPropertiesSimulated_0) (JR.get-field f_NULL_GROUP_ARRAY (GroupFactory.jm_getInstance_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (Health.jstatic_NULL_HEALTH) (NullRTSFormInputFactory.jm_getInstance_0) _nullAnimationInterfaceFactoryInterface _nullIndexedAnimationInterfaceFactoryInterface _nullAnimationInterfaceFactoryInterface _nullAnimationInterfaceFactoryInterface _nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory.jm_getFactoryInstance_0) (RectangleFactory.jstatic_SINGLETON) 0 0)))))

(define (BuildingLayer.jm_getStaticType_0)
  (JR.clinitChain AdvancedRTSGameLayer%)
    (let ()
      (let/ec jreturn
        (jreturn 2))))



