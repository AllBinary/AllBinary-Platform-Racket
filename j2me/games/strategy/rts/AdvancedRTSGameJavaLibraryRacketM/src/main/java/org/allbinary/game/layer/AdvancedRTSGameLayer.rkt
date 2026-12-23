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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/game/combat/destroy/event/DestroyedEventListenerInterface.rkt"
  "./RTSLayer.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/Canvas.rkt" (Canvas.jstatic_RIGHT Canvas.jstatic_LEFT)])
(lazy-require ["../../../../org/allbinary/animation/NullAnimationFactory.rkt" (NullAnimationFactory.jm_getFactoryInstance_0)])
(lazy-require ["../../../../org/allbinary/animation/NullIndexedAnimationFactory.rkt" (NullIndexedAnimationFactory.jm_getFactoryInstance_0)])
(lazy-require ["../../../../org/allbinary/direction/DirectionFactory.rkt" (DirectionFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/GameTypeFactory.rkt" (GameTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/combat/destroy/event/DestroyedEventHandler.rkt" (DestroyedEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/health/Health.rkt" (Health.jstatic_NULL_HEALTH)])
(lazy-require ["../../../../org/allbinary/game/identification/GroupFactory.rkt" (GroupFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/input/event/GameKeyEventFactory.rkt" (GameKeyEventFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/input/form/NullRTSFormInputFactory.rkt" (NullRTSFormInputFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/building/event/BuildingEventHandler.rkt" (BuildingEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/waypoint/Waypoint2LogHelper.rkt" (Waypoint2LogHelper.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/waypoint/Waypoint2SelectedLogHelper.rkt" (Waypoint2SelectedLogHelper.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/waypoint/WaypointLogHelper.rkt" (WaypointLogHelper.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/waypoint/WaypointRunnableLogHelper.rkt" (WaypointRunnableLogHelper.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/waypoint/WaypointRunnableSelectedLogHelper.rkt" (WaypointRunnableSelectedLogHelper.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/waypoint/WaypointSelectedLogHelper.rkt" (WaypointSelectedLogHelper.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/multiplayer/layer/RemoteInfo.rkt" (RemoteInfo.jstatic_REMOTE_INFO)])
(lazy-require ["../../../../org/allbinary/game/tick/NullTickable.rkt" (NullTickable.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/view/TileLayerPositionIntoViewPosition.rkt" (TileLayerPositionIntoViewPosition.jnew_0)])
(lazy-require ["../../../../org/allbinary/graphics/RectangleFactory.rkt" (RectangleFactory.jstatic_SINGLETON)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/math/FrameUtil.rkt" (FrameUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/graphics/geography/map/GeographicMapDirectionUtil.rkt" (GeographicMapDirectionUtil.jm_getInstance_0)])
(lazy-require ["./NullPathFindingLayer.rkt" (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER)])
(lazy-require ["./AdvancedRTSProperties.rkt" (AdvancedRTSProperties.jm_createPropertiesSimulated_0)])
(lazy-require ["./WaypointBehaviorBase.rkt" (WaypointBehaviorBase.jnew_0)])
(lazy-require ["./RTSLayerUtil.rkt" (RTSLayerUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./RTSLayer.rkt"))
(provide (all-from-out "../../../../org/allbinary/game/combat/destroy/event/DestroyedEventListenerInterface.rkt"))

(define AdvancedRTSGameLayer%
  (class RTSLayer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.AdvancedRTSGameLayer")
    (field [f_shakeListener JR.null])
    (field [f_vibration JR.null])
    (field [f_duration 0])
    (field [f_parentLayer JR.null])
    (field [f_waypointBehaviorBase JR.null])
    (define/override (jm_updateWaypointBehavior_1 _geographicMapInterface)
    (let ()
      (let/ec jreturn
        (super jm_updateWaypointBehavior_1 _geographicMapInterface)
        (JR.send (JR.send (JR.send this jm_getWaypointBehavior_0) jm_getWaypoint_0) jm_setAllBinaryGameLayerManager_1 (JR.get-field f_allBinaryGameLayerManagerP this)))))
    (define/public (jm_initVisibility_1 _rtsPlayerLayerInterface)
    (let ([_advancedRTSPlayerLayerInterface JR.null])
      (let/ec jreturn
        (set! _advancedRTSPlayerLayerInterface _rtsPlayerLayerInterface)
        (if (or (JR.send _advancedRTSPlayerLayerInterface jm_isLocalPlayer_0) (eq? (JR.send _advancedRTSPlayerLayerInterface jm_getGameType_0) (JR.get-field f_BOT (GameTypeFactory.jm_getInstance_0))))
            (begin
            (JR.send this jm_setVisible_1 #t))
            (begin
            (JR.send this jm_setVisible_1 #f))))))
    (define/override (jm_construct_1 _rtsPlayerLayerInterface)
    (let ()
      (let/ec jreturn
        (super jm_construct_1 _rtsPlayerLayerInterface)
        (JR.send this jm_initVisibility_1 _rtsPlayerLayerInterface)
        (JR.send (BuildingEventHandler.jm_getInstance_0) jm_addListenerInterface_1 (JR.send (JR.send this jm_getWaypointBehavior_0) jm_getWaypoint_0)))))
    (define/override (jm_setDestroyed_1 _destroyed)
    (let ()
      (let/ec jreturn
        (super jm_setDestroyed_1 _destroyed)
        (when (JR.send this jm_isDestroyed_0)
            (begin
            (JR.send (BuildingEventHandler.jm_getInstance_0) jm_removeListener_1 (JR.send (JR.send this jm_getWaypointBehavior_0) jm_getWaypoint_0))
            (JR.send (BuildingEventHandler.jm_getInstance_0) jm_removeListener_1 this)
            (JR.send (DestroyedEventHandler.jm_getInstance_0) jm_addListener_1 this)
            (JR.send (RTSLayerUtil.jm_getInstance_0) jm_destroyAndClear_1 (JR.send (JR.send this jm_getWaypointBehavior_0) jm_getOwnedWaypointList_0)))))))
    (define/override (jm_getParentLayer_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_parentLayer this)))))
    (define/public (jm_setParentLayer_1 _parentLayer)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_parentLayer this _parentLayer))))
    (define/override (jm_getWaypointBehavior_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_waypointBehaviorBase this)))))
    (define/public (jm_setWaypointBehavior_1 _unitWaypointHelper)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_waypointBehaviorBase this _unitWaypointHelper))))
    (define/override (jm_getWaypointLogHelper_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_waypointLogHelperP this)))))
    (define/override (jm_getWaypoint2LogHelper_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_waypoint2LogHelperP this)))))
    (define/override (jm_getWaypointRunnableLogHelper_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_waypointRunnableLogHelperP this)))))
    (define/override (jm_shouldAddWaypointFromBuilding_0)
    (let ([_parentAdvancedRTSGameLayer JR.null])
      (let/ec jreturn
        (when (not (eq? (JR.get-field f_parentLayer this) (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER)))
            (begin
            (set! _parentAdvancedRTSGameLayer (JR.get-field f_parentLayer this))
            (when (not (= (JR.send _parentAdvancedRTSGameLayer jm_getType_0) 1))
                (begin
                (jreturn #t)))))
        (jreturn #f))))
    (define/override (jm_isWaypointListEmptyOrOnlyTargets_0)
    (let ()
      (let/ec jreturn
        (when (not (= (JR.send this jm_getType_0) 1))
            (begin
            (jreturn #t)))
        (jreturn #f))))
    (define/override (jm_buildingChase_2 _allbinaryLayer _cellPosition)
    (let ([_geographicMapCellPosition JR.null][_buildingDirection JR.null][_angleInfo JR.null][_angle JR.null][_gameKeyEventFactory JR.null])
      (let/ec jreturn
        (set! _geographicMapCellPosition (JR.send this jm_getCurrentGeographicMapCellPosition_0))
        (set! _buildingDirection (JR.send (GeographicMapDirectionUtil.jm_getInstance_0) jm_getDirectionFromCellPositionToAdjacentCellPosition_2 _geographicMapCellPosition _cellPosition))
        (set! _angleInfo (JR.send (JR.send this jm_getRotationAnimationInterface_0) jm_getAngleInfoP_0))
        (set! _angle (JR.send (FrameUtil.jm_getInstance_0) jm_adjustAngleToFrameAngle_1 (JR.i32 (+ (JR.send _angleInfo jm_getAngle_0) 90))))
        (set! _gameKeyEventFactory (GameKeyEventFactory.jm_getInstance_0))
        (if (eq? _buildingDirection (JR.get-field f_UP (DirectionFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_rtsLayer2LogHelper this) jm_buildingAbove_1 this)
            (if (and (> _angle 180) (< _angle 360))
                (begin
                (JR.send (JR.get-field f_rtsLayer2LogHelper this) jm_buildingChaseLeft_2 this _angle)
                (JR.send (JR.send this jm_getGameKeyEventList_0) jm_add_1 (JR.send _gameKeyEventFactory jm_getInstanceForKey_2 this (Canvas.jstatic_LEFT)))
                (when (<= _angle 190)
                    (begin
                    (jreturn #t))))
                (begin
                (JR.send (JR.get-field f_rtsLayer2LogHelper this) jm_buildingChaseRight_2 this _angle)
                (JR.send (JR.send this jm_getGameKeyEventList_0) jm_add_1 (JR.send _gameKeyEventFactory jm_getInstanceForKey_2 this (Canvas.jstatic_RIGHT)))
                (when (>= _angle 170)
                    (begin
                    (jreturn #t))))))
            (if (eq? _buildingDirection (JR.get-field f_DOWN (DirectionFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_rtsLayer2LogHelper this) jm_buildingDown_1 this)
            (if (and (> _angle 180) (< _angle 360))
                (begin
                (JR.send (JR.get-field f_rtsLayer2LogHelper this) jm_buildingChaseLeft_2 this _angle)
                (JR.send (JR.send this jm_getGameKeyEventList_0) jm_add_1 (JR.send _gameKeyEventFactory jm_getInstanceForKey_2 this (Canvas.jstatic_RIGHT)))
                (when (> _angle 315)
                    (begin
                    (jreturn #t))))
                (begin
                (JR.send (JR.get-field f_rtsLayer2LogHelper this) jm_buildingChaseRight_2 this _angle)
                (JR.send (JR.send this jm_getGameKeyEventList_0) jm_add_1 (JR.send _gameKeyEventFactory jm_getInstanceForKey_2 this (Canvas.jstatic_LEFT)))
                (when (< _angle 45)
                    (begin
                    (jreturn #t))))))
            (if (eq? _buildingDirection (JR.get-field f_LEFT (DirectionFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_rtsLayer2LogHelper this) jm_buildingLeft_0)
            (if (and (> _angle 90) (< _angle 270))
                (begin
                (JR.send (JR.get-field f_rtsLayer2LogHelper this) jm_buildingChaseDown_2 this _angle)
                (JR.send (JR.send this jm_getGameKeyEventList_0) jm_add_1 (JR.send _gameKeyEventFactory jm_getInstanceForKey_2 this (Canvas.jstatic_LEFT)))
                (when (< _angle 135)
                    (begin
                    (jreturn #t))))
                (begin
                (JR.send (JR.get-field f_rtsLayer2LogHelper this) jm_buildingChaseUp_2 this _angle)
                (JR.send (JR.send this jm_getGameKeyEventList_0) jm_add_1 (JR.send _gameKeyEventFactory jm_getInstanceForKey_2 this (Canvas.jstatic_RIGHT)))
                (when (> _angle 45)
                    (begin
                    (jreturn #t))))))
            (if (eq? _buildingDirection (JR.get-field f_RIGHT (DirectionFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_rtsLayer2LogHelper this) jm_buildingRight_0)
            (if (and (> _angle 90) (< _angle 270))
                (begin
                (JR.send (JR.get-field f_rtsLayer2LogHelper this) jm_buildingChaseDown_2 this _angle)
                (JR.send (JR.send this jm_getGameKeyEventList_0) jm_add_1 (JR.send _gameKeyEventFactory jm_getInstanceForKey_2 this (Canvas.jstatic_RIGHT)))
                (when (> _angle 225)
                    (begin
                    (jreturn #t))))
                (begin
                (JR.send (JR.get-field f_rtsLayer2LogHelper this) jm_buildingChaseUp_2 this _angle)
                (JR.send (JR.send this jm_getGameKeyEventList_0) jm_add_1 (JR.send _gameKeyEventFactory jm_getInstanceForKey_2 this (Canvas.jstatic_LEFT)))
                (when (and (< _angle 315) (> _angle 180))
                    (begin
                    (jreturn #t))))))
            (begin
            (jreturn #t))))))
        (jreturn #f))))
    (define/override (jm_getSurroundingGeographicMapCellPositionList_0)
    (let ([_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null])
      (let/ec jreturn
        (set! _geographicMapCompositeInterface (JR.get-field f_allBinaryGameLayerManagerP this))
        (set! _geographicMapInterface (vector-ref (JR.send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
        (JR.send (JR.get-field f_geographicMapCellPositionAreaBase this) jm_update_1 _geographicMapInterface)
        (jreturn (JR.send (JR.get-field f_geographicMapCellPositionAreaBase this) jm_getSurroundingGeographicMapCellPositionList_0)))))
    (define/override (jm_setSelected_1 _selected)
    (let ()
      (let/ec jreturn
        (super jm_setSelected_1 _selected)
        (when (JR.get-field f_debug this)
            (begin
            (if _selected
                (begin
                (JR.set-field! f_waypointLogHelperP this (WaypointSelectedLogHelper.jm_getInstance_0))
                (JR.set-field! f_waypoint2LogHelperP this (Waypoint2SelectedLogHelper.jm_getInstance_0))
                (JR.set-field! f_waypointRunnableLogHelperP this (WaypointRunnableSelectedLogHelper.jm_getInstance_0)))
                (begin
                (JR.set-field! f_waypointLogHelperP this (WaypointLogHelper.jm_getInstance_0))
                (JR.set-field! f_waypoint2LogHelperP this (Waypoint2LogHelper.jm_getInstance_0))
                (JR.set-field! f_waypointRunnableLogHelperP this (WaypointRunnableLogHelper.jm_getInstance_0)))))))))
    (define/override (jm_onDestroyed_1 _destroyedEvent)
    (let ([_layerInterface JR.null][_waypoint JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "onDestroyed" _e)))])
            (set! _layerInterface (JR.send _destroyedEvent jm_getLayerInterface_0))
            (when (eq? _layerInterface this)
                (begin
                (JR.send (DestroyedEventHandler.jm_getInstance_0) jm_removeListener_1 this)
                (set! _waypoint (JR.send (JR.send this jm_getWaypointBehavior_0) jm_getWaypoint_0))
                (JR.send _waypoint jm_reset_0)))))))))
(define (AdvancedRTSGameLayer.jclassValue) AdvancedRTSGameLayer%)
(JR.registerType "AdvancedRTSGameLayer" AdvancedRTSGameLayer%)

(JR.registerClass! AdvancedRTSGameLayer% RTSLayer% #f)

(define (AdvancedRTSGameLayer.jinit_18 this _remoteInfo _parentLayer _advancedRTSProperties _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y _viewPosition)
  (RTSLayer.jinit_16 this _remoteInfo _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y _viewPosition)
    
    
    
    (set-field! f_parentLayer this (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER))
    (set-field! f_waypointBehaviorBase this (NullTickable.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setVisible_1 #f)
        (JR.send this jm_setWaypointBehavior_1 (WaypointBehaviorBase.jnew_0))
        (JR.set-field! f_shakeListener this (JR.get-field f_shakeListener _advancedRTSProperties))
        (JR.set-field! f_vibration this (JR.get-field f_vibration _advancedRTSProperties))
        (JR.set-field! f_duration this (JR.get-field f_duration _advancedRTSProperties))
        (JR.send this jm_setParentLayer_1 _parentLayer))))
(define (AdvancedRTSGameLayer.jnew_18 _remoteInfo _parentLayer _advancedRTSProperties _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y _viewPosition)
  (JR.clinitChain RTSLayer%)
  (define this (new AdvancedRTSGameLayer% [jclass "AdvancedRTSGameLayer"]))
  (AdvancedRTSGameLayer.jinit_18 this _remoteInfo _parentLayer _advancedRTSProperties _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y _viewPosition)
  this)

(define (AdvancedRTSGameLayer.jm_createSimulated_0)
  (JR.clinitChain RTSLayer%)
    (let ([_nullAnimationInterfaceFactoryInterface JR.null][_nullIndexedAnimationInterfaceFactoryInterface JR.null])
      (let/ec jreturn
        (set! _nullAnimationInterfaceFactoryInterface (NullAnimationFactory.jm_getFactoryInstance_0))
        (set! _nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory.jm_getFactoryInstance_0))
        (jreturn (AdvancedRTSGameLayer.jnew_18 (RemoteInfo.jstatic_REMOTE_INFO) (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER) (AdvancedRTSProperties.jm_createPropertiesSimulated_0) (JR.get-field f_NULL_GROUP_ARRAY (GroupFactory.jm_getInstance_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (Health.jstatic_NULL_HEALTH) (NullRTSFormInputFactory.jm_getInstance_0) _nullAnimationInterfaceFactoryInterface _nullIndexedAnimationInterfaceFactoryInterface _nullAnimationInterfaceFactoryInterface _nullAnimationInterfaceFactoryInterface _nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory.jm_getFactoryInstance_0) (RectangleFactory.jstatic_SINGLETON) 0 0 (TileLayerPositionIntoViewPosition.jnew_0))))))



