#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2002 AllBinary 
;;  
;; By agreeing to this license you and any business entity you represent are 
;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;  
;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;  
;; Created By: Travis Berthelot  
;; Generated Code Do Not Modify
;; package org.allbinary.game.input.form

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./BuildingRTSFormInput.rkt")
(lazy-require ["../../../../../org/allbinary/game/layer/RTSLayerEvent.rkt" (RTSLayerEvent.jnew_1)])
(lazy-require ["../../../../../org/allbinary/game/layer/building/event/BuildingEventHandler.rkt" (BuildingEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/building/event/LocalPlayerBuildingEventHandler.rkt" (LocalPlayerBuildingEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/waypoint/WaypointCellPositionHistory.rkt" (WaypointCellPositionHistory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/java/bool/BooleanFactory.rkt" (BooleanFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/NullPathFindingLayer.rkt" (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER)])
(lazy-require ["../../../../../org/allbinary/game/layer/hud/event/GameNotificationEvent.rkt" (GameNotificationEvent.jnew_5)])
(lazy-require ["../../../../../org/allbinary/game/layer/hud/event/GameNotificationEventHandler.rkt" (GameNotificationEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/audio/ErrorSound.rkt" (ErrorSound.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory.rkt" (DropCellPositionHistory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./BuildingRTSFormInput.rkt"))

(define BuildingAdvancedRTSFormInput%
  (class BuildingRTSFormInput%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.form.BuildingAdvancedRTSFormInput")
    (field [f_atLeastOneHouseGameNotificationEvent JR.null])
    (field [f_BUILD_BUILDING_RTS_LAYER_EVENT JR.null])
    (define/override (jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
    (let ([_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null])
      (let/ec jreturn
        (super jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
        (set! _geographicMapCompositeInterface _allBinaryGameLayerManager)
        (set! _geographicMapInterface (vector-ref (JR.send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
        (JR.send (JR.get-field f_atLeastOneHouseGameNotificationEvent this) jm_setBasicColorP_1 (JR.send _geographicMapInterface jm_getForegroundBasicColor_0)))))
    (define/override (jm_isPositionBlocked_0)
    (let ()
      (let/ec jreturn
        (if (or (JR.send (DropCellPositionHistory.jm_getInstance_0) jm_isCellPositionWithDrop_1 (JR.send this jm_getSelectedGeographicCellPosition_0)) (JR.send (WaypointCellPositionHistory.jm_getInstance_0) jm_isCellPositionWithDrop_1 (JR.send this jm_getSelectedGeographicCellPosition_0)))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/override (jm_isBuildAttemptValid_2 _rtsPlayerLayerInterface _layerInterface)
    (let ([_advancedRTSPlayerLayerInterface JR.null][_advancedPlayerOwnedRTSLayers JR.null][_totalHouses JR.null])
      (let/ec jreturn
        (set! _advancedRTSPlayerLayerInterface _rtsPlayerLayerInterface)
        (set! _advancedPlayerOwnedRTSLayers (JR.send _advancedRTSPlayerLayerInterface jm_getAdvancedPlayerOwnedRTSLayers_0))
        (set! _totalHouses (JR.send (JR.send _advancedPlayerOwnedRTSLayers jm_getHouseList_0) jm_size_0))
        (when (and (< _totalHouses 1) (< (JR.send (JR.send _layerInterface jm_getName_0) jm_indexOf_1 " House") 0))
            (begin
            (JR.send _rtsPlayerLayerInterface jm_add_1 (ErrorSound.jm_getInstance_0))
            (when (not (JR.send _rtsPlayerLayerInterface jm_implmentsArtificialIntelligenceCompositeInterface_0))
                (begin
                (JR.send (GameNotificationEventHandler.jm_getInstance_0) jm_fireEvent_1 (JR.get-field f_atLeastOneHouseGameNotificationEvent this))))
            (jreturn #f)))
        (jreturn (super jm_isBuildAttemptValid_2 _rtsPlayerLayerInterface _layerInterface)))))
    (define/override (jm_add_3 _rtsPlayerLayerInterface _layerManager _layerInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_BUILD_BUILDING_RTS_LAYER_EVENT this) jm_setRtsLayer_1 _layerInterface)
        (JR.send (BuildingEventHandler.jm_getInstance_0) jm_fireEvent_1 (JR.get-field f_BUILD_BUILDING_RTS_LAYER_EVENT this))
        (when (JR.send _rtsPlayerLayerInterface jm_isLocalPlayer_0)
            (begin
            (JR.send (LocalPlayerBuildingEventHandler.jm_getInstance_0) jm_fireEvent_1 (JR.get-field f_BUILD_BUILDING_RTS_LAYER_EVENT this))))
        (super jm_add_3 _rtsPlayerLayerInterface _layerManager _layerInterface))))))
(define (BuildingAdvancedRTSFormInput.jclassValue) BuildingAdvancedRTSFormInput%)
(JR.registerType "BuildingAdvancedRTSFormInput" BuildingAdvancedRTSFormInput%)

(JR.registerClass! BuildingAdvancedRTSFormInput% BuildingRTSFormInput% #f)

(define (BuildingAdvancedRTSFormInput.jinit_2 this _groupInterface _isUnitProducer)
  (BuildingRTSFormInput.jinit_2 this _groupInterface _isUnitProducer)
    
    (set-field! f_BUILD_BUILDING_RTS_LAYER_EVENT this (RTSLayerEvent.jnew_1 (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER)))
    (let ([_basicColorFactory JR.null])
      (let/ec jreturn
        (void)
        (set! _basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (JR.set-field! f_atLeastOneHouseGameNotificationEvent this (GameNotificationEvent.jnew_5 this "Build At Least One House First" (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 2) (JR.get-field f_WHITE _basicColorFactory) (JR.get-field f_FALSE (BooleanFactory.jm_getInstance_0)))))))
(define (BuildingAdvancedRTSFormInput.jnew_2 _groupInterface _isUnitProducer)
  (JR.clinitChain BuildingRTSFormInput%)
  (define this (new BuildingAdvancedRTSFormInput% [jclass "BuildingAdvancedRTSFormInput"]))
  (BuildingAdvancedRTSFormInput.jinit_2 this _groupInterface _isUnitProducer)
  this)



