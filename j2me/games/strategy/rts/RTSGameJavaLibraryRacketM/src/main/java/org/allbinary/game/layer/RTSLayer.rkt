#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2003 AllBinary 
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
  "../../../../org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer.rkt"
  "../../../../org/allbinary/game/input/GameInputInterface.rkt"
  "../../../../org/allbinary/game/input/GameKeyEventSourceInterface.rkt"
  "../../../../org/allbinary/game/tick/TickableInterface.rkt"
  "./RTSInterface.rkt"
  "./PathFindingLayerInterface.rkt")
(lazy-require ["../../../../org/allbinary/animation/NullAnimationFactory.rkt" (NullAnimationFactory.jm_getFactoryInstance_0)])
(lazy-require ["../../../../org/allbinary/animation/NullIndexedAnimationFactory.rkt" (NullIndexedAnimationFactory.jm_getFactoryInstance_0)])
(lazy-require ["../../../../org/allbinary/game/combat/destroy/DestroyedLayerProcessor.rkt" (DestroyedLayerProcessor.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/health/Health.rkt" (Health.jstatic_NULL_HEALTH)])
(lazy-require ["../../../../org/allbinary/game/identification/GroupFactory.rkt" (GroupFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/input/GameInputProcessorUtil.rkt" (GameInputProcessorUtil.jm_init_1)])
(lazy-require ["../../../../org/allbinary/game/input/InputFactory.rkt" (InputFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/input/form/NullRTSFormInputFactory.rkt" (NullRTSFormInputFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/waypoint/Waypoint2LogHelper.rkt" (Waypoint2LogHelper.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/waypoint/WaypointLogHelper.rkt" (WaypointLogHelper.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/waypoint/WaypointRunnableLogHelper.rkt" (WaypointRunnableLogHelper.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/view/TileLayerPositionIntoViewPosition.rkt" (TileLayerPositionIntoViewPosition.jnew_0)])
(lazy-require ["../../../../org/allbinary/graphics/RectangleFactory.rkt" (RectangleFactory.jstatic_SINGLETON)])
(lazy-require ["../../../../org/allbinary/graphics/form/ScrollSelectionForm.rkt" (ScrollSelectionForm.jm_getNullScrollSelectionForm_0)])
(lazy-require ["../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(lazy-require ["../../../../org/allbinary/view/event/ViewPositionEventHandler.rkt" (ViewPositionEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/multiplayer/layer/RemoteInfo.rkt" (RemoteInfo.jstatic_REMOTE_INFO)])
(lazy-require ["../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/math/LayerDistanceUtil.rkt" (LayerDistanceUtil.jm_getInstance_0)])
(lazy-require ["./RTSLayer2LogHelper.rkt" (RTSLayer2LogHelper.jm_getInstance_0)])
(lazy-require ["./GeographicMapCellPositionArea.rkt" (GeographicMapCellPositionArea.jnew_1)])
(lazy-require ["./RTSLayerUtil.rkt" (RTSLayerUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer.rkt"))
(provide (all-from-out "../../../../org/allbinary/game/tick/TickableInterface.rkt"))
(provide (all-from-out "../../../../org/allbinary/game/input/GameInputInterface.rkt"))
(provide (all-from-out "../../../../org/allbinary/game/input/GameKeyEventSourceInterface.rkt"))
(provide (all-from-out "./RTSInterface.rkt"))
(provide (all-from-out "./PathFindingLayerInterface.rkt"))

(define RTSLayer%
  (class MultiPlayerGameLayer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.RTSLayer")
    (inherit/super jm_paintFirst_1)
    (field [f_debug #f])
    (field [f_showMoreCaptionStates #f])
    (field [f_inputProcessorArray JR.null])
    (field [f_rtsLayer2LogHelper JR.null])
    (field [f_waypointLogHelperP JR.null])
    (field [f_waypoint2LogHelperP JR.null])
    (field [f_waypointRunnableLogHelperP JR.null])
    (field [f_rtsFormInput JR.null])
    (field [f_verticleBuildAnimationInterface JR.null])
    (field [f_rangeAnimation JR.null])
    (field [f_initRangeAnimation JR.null])
    (field [f_sensorRangeAnimation JR.null])
    (field [f_initSensorRangeAnimation JR.null])
    (field [f_baseAnimationInterface JR.null])
    (field [f_buildFrameTimeHelper JR.null])
    (field [f_buildAnimationInterface JR.null])
    (field [f_animationInterface JR.null])
    (field [f_initAnimationInterface JR.null])
    (field [f_indexedButShouldBeRotationAnimationInterface JR.null])
    (field [f_emptyAnimationInterface JR.null])
    (field [f_destroyAnimationInterface JR.null])
    (field [f_fireTimeHelper JR.null])
    (field [f_rootName JR.null])
    (field [f_hashtable JR.null])
    (field [f_BUILD_VALUE 0])
    (field [f_geographicMapCellPositionAreaBase JR.null])
    (field [f_healthInterface JR.null])
    (field [f_level 0])
    (field [f_maxLevel 0])
    (field [f_hackVerticleBuild 0])
    (field [f_slightAngle 0])
    (field [f_percentCompleteP 0])
    (field [f_destroyed #f])
    (field [f_selected #f])
    (field [f_rtsLayerUtil JR.null])
    (field [f_layerDistanceUtil JR.null])
    (define/override (jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
    (let ([_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null][_tiledLayer JR.null][_viewPosition2 JR.null])
      (let/ec jreturn
        (super jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
        (set! _geographicMapCompositeInterface (JR.get-field f_allBinaryGameLayerManagerP this))
        (set! _geographicMapInterface (vector-ref (JR.send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
        (set! _tiledLayer (JR.send _geographicMapInterface jm_getAllBinaryTiledLayer_0))
        (set! _viewPosition2 (JR.send this jm_getViewPosition_0))
        (JR.send _viewPosition2 jm_setTiledLayer_1 _tiledLayer)
        (JR.send this jm_updateWaypointBehavior_1 _geographicMapInterface))))
    (define/public (jm_updateWaypointBehavior_1 _geographicMapInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_geographicMapCellPositionAreaBase this) jm_update_1 _geographicMapInterface))))
    (define/public (jm_construct_1 _rtsPlayerLayerInterface)
    (let ()
      (let/ec jreturn
        (JR.send (ViewPositionEventHandler.jm_getInstance_0) jm_addListener_1 this)
        (JR.set-field! f_animationInterface this (JR.get-field f_buildAnimationInterface this))
        (JR.set-field! f_hackVerticleBuild this 0))))
    (define/public (jm_select_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_rangeAnimation this (JR.get-field f_initRangeAnimation this))
        (JR.set-field! f_sensorRangeAnimation this (JR.get-field f_initSensorRangeAnimation this))
        (JR.send this jm_setSelected_1 #t))))
    (define/public (jm_deselect_0)
    (let ([_animation JR.null])
      (let/ec jreturn
        (set! _animation (JR.send (NullAnimationFactory.jm_getFactoryInstance_0) jm_getInstance_1 0))
        (JR.set-field! f_rangeAnimation this _animation)
        (JR.set-field! f_sensorRangeAnimation this _animation)
        (JR.send this jm_setSelected_1 #f))))
    (define/public (jm_setSelected_1 _selected)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_selected this _selected))))
    (define/public (jm_isSelected_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_selected this)))))
    (define/public (jm_getPercentComplete_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_percentCompleteP this)))))
    (define/public (jm_getScrollSelectionForm_0)
    (let ()
      (let/ec jreturn
        (jreturn (ScrollSelectionForm.jm_getNullScrollSelectionForm_0)))))
    (define/public (jm_initInputProcessors_0)
    (let ()
      (let/ec jreturn
        (GameInputProcessorUtil.jm_init_1 (JR.get-field f_inputProcessorArray this)))))
    (define/public (jm_processBuiltTick_1 _allBinaryLayerManager)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_animationInterface this (JR.get-field f_indexedButShouldBeRotationAnimationInterface this)))))
    (define/override (jm_processTick_1 _allBinaryLayerManager)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "processTick" _e)))])
            (if (JR.send this jm_isCompleted_0)
                (begin
                (JR.send this jm_processBuiltTick_1 _allBinaryLayerManager))
                (begin
                (JR.send this jm_build_0)))))))
    (define/override (jm_processInput_1 _layerManager)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_reload_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_onMovement_1 _trackingEvent)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_onMovementFound_1 _trackingEvent)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_paint_1 _graphics)
    (let ([_viewPosition JR.null][_viewX JR.null][_viewY JR.null])
      (let/ec jreturn
        (super jm_paintFirst_1 _graphics)
        (set! _viewPosition (JR.send this jm_getViewPosition_0))
        (set! _viewX (JR.send _viewPosition jm_getX_0))
        (set! _viewY (JR.send _viewPosition jm_getY_0))
        (JR.send (JR.send this jm_getAnimationInterface_0) jm_paintXY_3 _graphics _viewX _viewY))))
    (define/override (jm_damage_2 _damage _damageType)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getSourceId_0)
    (let ()
      (let/ec jreturn
        (jreturn (RTSLayer.jstatic_id)))))
    (define/public (jm_downgrade_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_rtsLayerUtil this) jm_downgrade_1 this))))
    (define/public (jm_upgrade_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_rtsLayerUtil this) jm_upgrade_1 this))))
    (define/public (jm_isCompleted_0)
    (let ()
      (let/ec jreturn
        (if (< (JR.get-field f_hackVerticleBuild this) (JR.get-field f_BUILD_VALUE this))
            (begin
            (jreturn #f))
            (begin
            (jreturn #t))))))
    (define/public (jm_build_0)
    (let ()
      (let/ec jreturn
        (when (JR.send (JR.get-field f_buildFrameTimeHelper this) jm_isTimeTNT_0)
            (begin
            (JR.set-field! f_animationInterface this (JR.get-field f_buildAnimationInterface this))
            (JR.send (JR.get-field f_verticleBuildAnimationInterface this) jm_nextFrame_0)
            (JR.update! (JR.get-field f_hackVerticleBuild this) jold (JR.i32 (+ jold 1)))))
        (JR.set-field! f_percentCompleteP this (JR.idiv (JR.i32 (* 100 (JR.get-field f_hackVerticleBuild this))) (JR.get-field f_BUILD_VALUE this)))
        (JR.send (JR.send this jm_getHudPaintable_0) jm_updateInfo_0))))
    (define/public (jm_isSelfUpgradeable_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/public (jm_getCost_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_rtsLayerUtil this) jm_getCost_1 this)))))
    (define/public (jm_getDowngradeCost_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_rtsLayerUtil this) jm_getDowngradeCost_1 this)))))
    (define/public (jm_getUpgradeCost_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_rtsLayerUtil this) jm_getUpgradeCost_1 this)))))
    (define/public (jm_isUpgradeable_0)
    (let ()
      (let/ec jreturn
        (if (< (JR.send this jm_getLevel_0) (JR.send this jm_getMaxLevel_0))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_isDowngradeable_0)
    (let ()
      (let/ec jreturn
        (if (> (JR.send this jm_getLevel_0) 1)
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_getLevel_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_level this)))))
    (define/public (jm_setLevel_1 _level)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_level this _level))))
    (define/public (jm_getVerticleBuildAnimationInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_verticleBuildAnimationInterface this)))))
    (define/public (jm_getAnimationInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_animationInterface this)))))
    (define/public (jm_setAnimationInterface_1 _animationInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_animationInterface this _animationInterface))))
    (define/public (jm_setTarget_1 _targetGameLayer)
    (let ([_anotherTargetDistance JR.null][_waypointBehaviorBase JR.null])
      (let/ec jreturn
        (set! _anotherTargetDistance (JR.send (JR.get-field f_layerDistanceUtil this) jm_getDistance_2 this _targetGameLayer))
        (set! _waypointBehaviorBase (JR.send this jm_getWaypointBehavior_0))
        (JR.send _waypointBehaviorBase jm_setTargetWithDistance_2 _targetGameLayer _anotherTargetDistance))))
    (define/public (jm_createHudPaintable_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getHudPaintable_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getMaxLevel_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_maxLevel this)))))
    (define/public (jm_setMaxLevel_1 _maxLevel)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_maxLevel this _maxLevel))))
    (define/public (jm_getHealthInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_healthInterface this)))))
    (define/public (jm_setHealthInterface_1 _healthInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_healthInterface this _healthInterface))))
    (define/public (jm_getRTSFormInput_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_rtsFormInput this)))))
    (define/override (jm_isDestroyed_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_destroyed this)))))
    (define/public (jm_setDestroyed_1 _destroyed)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_destroyed this _destroyed)
        (when (JR.send this jm_isDestroyed_0)
            (begin
            (JR.send (DestroyedLayerProcessor.jm_getInstance_0) jm_add_1 this)
            (JR.send (ViewPositionEventHandler.jm_getInstance_0) jm_removeListener_1 this))))))
    (define/public (jm_getEndGeographicMapCellPositionList_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_geographicMapCellPositionAreaBase this) jm_getOccupyingGeographicMapCellPositionList_0)))))
    (define/public (jm_getGeographicMapCellPositionArea_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_geographicMapCellPositionAreaBase this)))))
    (define/public (jm_shouldHandleStartSameAsEnd_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/public (jm_handleCost_1 _ownerLayer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getWaypointBehavior_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getParentLayer_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getRTSLayer2LogHelper_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_rtsLayer2LogHelper this)))))
    (define/public (jm_getWaypointLogHelper_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_waypointLogHelperP this)))))
    (define/public (jm_getWaypoint2LogHelper_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_waypoint2LogHelperP this)))))
    (define/public (jm_getWaypointRunnableLogHelper_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_waypointRunnableLogHelperP this)))))
    (define/public (jm_shouldAddWaypointFromBuilding_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_getCaptionAnimationHelper_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_isShowMoreCaptionStates_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_showMoreCaptionStates this)))))
    (define/public (jm_init_2 _geographicMapCellHistory _geographicMapCellPositionBasicArrayList)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getCurrentGeographicMapCellPosition_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getTopLeftGeographicMapCellPosition_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getMoveOutOfBuildAreaPath_1 _geographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_setClosestGeographicMapCellHistory_1 _pathsList)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_teleportTo_1 _geographicMapCellPosition)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setLoad_1 _resource)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getSurroundingGeographicMapCellPositionList_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_trackTo_1 _reason)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_trackToDXY_2 _dx _dy)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_isWaypointListEmptyOrOnlyTargets_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_getTrackingEvent_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_buildingChase_2 _allbinaryLayer _cellPosition)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_allStop_0)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_implmentsTickableInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/override (jm_implmentsGameInputInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/public (jm_getRootName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_rootName this)))))
    (define/public (jm_getRotationAnimationInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_indexedButShouldBeRotationAnimationInterface this)))))
    (define/public (jm_setFrame_1 _index)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_getRotationAnimationInterface_0) jm_setFrame_1 _index))))
    (define/public (jm_setRotationAnimationInterface_1 _rotationAnimationInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_indexedButShouldBeRotationAnimationInterface this _rotationAnimationInterface))))))
(define (RTSLayer.jclassValue) RTSLayer%)
(JR.registerType "RTSLayer" RTSLayer%)

(JR.registerClass! RTSLayer% MultiPlayerGameLayer% #f)

(define RTSLayer.jcell_id 'jnone)
(define (RTSLayer.jstatic_id)
  (when (eq? RTSLayer.jcell_id 'jnone) (set! RTSLayer.jcell_id 0))
  RTSLayer.jcell_id)
(define (RTSLayer.jsetstatic_id value)
  (JR.clinitChain MultiPlayerGameLayer%) (set! RTSLayer.jcell_id value))

(define RTSLayer.jcell_MAIN_INDEX 'jnone)
(define (RTSLayer.jstatic_MAIN_INDEX)
  (when (eq? RTSLayer.jcell_MAIN_INDEX 'jnone) (set! RTSLayer.jcell_MAIN_INDEX 0))
  RTSLayer.jcell_MAIN_INDEX)
(define (RTSLayer.jsetstatic_MAIN_INDEX value)
  (JR.clinitChain MultiPlayerGameLayer%) (set! RTSLayer.jcell_MAIN_INDEX value))

(define RTSLayer.jcell_SECONDARY_INDEX 'jnone)
(define (RTSLayer.jstatic_SECONDARY_INDEX)
  (when (eq? RTSLayer.jcell_SECONDARY_INDEX 'jnone) (set! RTSLayer.jcell_SECONDARY_INDEX 1))
  RTSLayer.jcell_SECONDARY_INDEX)
(define (RTSLayer.jsetstatic_SECONDARY_INDEX value)
  (JR.clinitChain MultiPlayerGameLayer%) (set! RTSLayer.jcell_SECONDARY_INDEX value))

(define (RTSLayer.jinit_16 this _remoteInfo _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y _viewPosition)
  (MultiPlayerGameLayer.jinit_5 this _remoteInfo _groupInterface _name _rectangle _viewPosition)
    (set-field! f_debug this #t)
    (set-field! f_showMoreCaptionStates this (JR.get-field f_debug this))
    (set-field! f_inputProcessorArray this (JR.newArray JR.null (JR.get-field f_MAX (InputFactory.jm_getInstance_0))))
    (set-field! f_rtsLayer2LogHelper this (RTSLayer2LogHelper.jm_getInstance_0))
    (set-field! f_waypointLogHelperP this (WaypointLogHelper.jm_getInstance_0))
    (set-field! f_waypoint2LogHelperP this (Waypoint2LogHelper.jm_getInstance_0))
    (set-field! f_waypointRunnableLogHelperP this (WaypointRunnableLogHelper.jm_getInstance_0))
    
    
    
    
    
    
    
    (set-field! f_buildFrameTimeHelper this (TimeDelayHelper.jnew_1 50))
    
    
    
    
    
    
    (set-field! f_fireTimeHelper this (TimeDelayHelper.jnew_1 700))
    
    (set-field! f_hashtable this (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0))
    (set-field! f_BUILD_VALUE this 63)
    
    (set-field! f_healthInterface this (Health.jstatic_NULL_HEALTH))
    (set-field! f_level this 1)
    (set-field! f_maxLevel this 1)
    (set-field! f_hackVerticleBuild this (JR.get-field f_BUILD_VALUE this))
    (set-field! f_slightAngle this 0)
    
    (set-field! f_destroyed this #f)
    (set-field! f_selected this #f)
    (set-field! f_rtsLayerUtil this (RTSLayerUtil.jm_getInstance_0))
    (set-field! f_layerDistanceUtil this (LayerDistanceUtil.jm_getInstance_0))
    (let ([_animation JR.null])
      (let/ec jreturn
        (void)
        (JR.send this jm_initInputProcessors_0)
        (JR.set-field! f_rootName this _rootName)
        (JR.set-field! f_healthInterface this _healthInterface)
        (JR.set-field! f_rtsFormInput this _rtsFormInput)
        (JR.send this jm_setPosition_3 _x _y (JR.get-field f_z this))
        (JR.set-field! f_verticleBuildAnimationInterface this (JR.send _verticleBuildAnimationInterfaceFactoryInterface jm_getInstance_1 0))
        (JR.set-field! f_buildAnimationInterface this (JR.send _buildAnimationInterfaceFactoryInterface jm_getInstance_1 0))
        (JR.set-field! f_baseAnimationInterface this (JR.send _baseAnimationInterfaceFactoryInterface jm_getInstance_1 0))
        (JR.set-field! f_emptyAnimationInterface this (JR.send _emptyAnimationInterfaceFactoryInterface jm_getInstance_1 0))
        (JR.set-field! f_indexedButShouldBeRotationAnimationInterface this (JR.send _animationInterfaceFactoryInterface jm_getInstance_1 0))
        (JR.set-field! f_initAnimationInterface this (JR.get-field f_indexedButShouldBeRotationAnimationInterface this))
        (JR.set-field! f_destroyAnimationInterface this (JR.send _proceduralAnimationInterfaceFactoryInterface jm_getInstanceAnimation_1 (JR.get-field f_indexedButShouldBeRotationAnimationInterface this)))
        (set! _animation (JR.send (NullAnimationFactory.jm_getFactoryInstance_0) jm_getInstance_1 0))
        (JR.set-field! f_rangeAnimation this _animation)
        (JR.set-field! f_initRangeAnimation this _animation)
        (JR.set-field! f_sensorRangeAnimation this _animation)
        (JR.set-field! f_initSensorRangeAnimation this _animation)
        (JR.set-field! f_animationInterface this (JR.get-field f_initAnimationInterface this))
        (JR.set-field! f_geographicMapCellPositionAreaBase this (GeographicMapCellPositionArea.jnew_1 this)))))
(define (RTSLayer.jnew_16 _remoteInfo _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y _viewPosition)
  (JR.clinitChain MultiPlayerGameLayer%)
  (define this (new RTSLayer% [jclass "RTSLayer"]))
  (RTSLayer.jinit_16 this _remoteInfo _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y _viewPosition)
  this)

(define (RTSLayer.jm_createSimulatedInstance_1 _remoteInfo)
  (JR.clinitChain MultiPlayerGameLayer%)
    (let ([_nullAnimationInterfaceFactoryInterface JR.null][_nullIndexedAnimationInterfaceFactoryInterface JR.null])
      (let/ec jreturn
        (set! _nullAnimationInterfaceFactoryInterface (NullAnimationFactory.jm_getFactoryInstance_0))
        (set! _nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory.jm_getFactoryInstance_0))
        (jreturn (RTSLayer.jnew_16 (RemoteInfo.jstatic_REMOTE_INFO) (JR.get-field f_NULL_GROUP_ARRAY (GroupFactory.jm_getInstance_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (Health.jstatic_NULL_HEALTH) (NullRTSFormInputFactory.jm_getInstance_0) _nullAnimationInterfaceFactoryInterface _nullIndexedAnimationInterfaceFactoryInterface _nullAnimationInterfaceFactoryInterface _nullAnimationInterfaceFactoryInterface _nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory.jm_getFactoryInstance_0) (RectangleFactory.jstatic_SINGLETON) 0 0 (TileLayerPositionIntoViewPosition.jnew_0))))))

(define (RTSLayer.jm_getMinStaticType_0)
  (JR.clinitChain MultiPlayerGameLayer%)
    (let ()
      (let/ec jreturn
        (jreturn 1))))

(define (RTSLayer.jm_getMaxStaticType_0)
  (JR.clinitChain MultiPlayerGameLayer%)
    (let ()
      (let/ec jreturn
        (jreturn 4))))

(define (RTSLayer.jm_isRTSLayer_1 _layerInterface)
  (JR.clinitChain MultiPlayerGameLayer%)
    (let ()
      (let/ec jreturn
        (when (and (>= (JR.send _layerInterface jm_getType_0) (RTSLayer.jm_getMinStaticType_0)) (<= (JR.send _layerInterface jm_getType_0) (RTSLayer.jm_getMaxStaticType_0)))
            (begin
            (jreturn #t)))
        (jreturn #f))))



