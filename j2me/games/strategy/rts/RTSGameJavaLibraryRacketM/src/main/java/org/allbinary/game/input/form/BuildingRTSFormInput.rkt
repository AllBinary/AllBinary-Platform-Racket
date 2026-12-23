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
;; package org.allbinary.game.input.form

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./RTSFormInput.rkt")
(lazy-require ["../../../../../org/allbinary/game/layer/RTSGameStrings.rkt" (RTSGameStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/audio/BuildingSound.rkt" (BuildingSound.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/java/bool/BooleanFactory.rkt" (BooleanFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/system/security/licensing/LockedFeatureNotificationUtil.rkt" (LockedFeatureNotificationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/system/security/licensing/LockedUtil.rkt" (LockedUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/hud/event/GameNotificationEvent.rkt" (GameNotificationEvent.jnew_5)])
(lazy-require ["../../../../../org/allbinary/game/layer/hud/event/GameNotificationEventHandler.rkt" (GameNotificationEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.rkt" (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/audio/ErrorSound.rkt" (ErrorSound.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.rkt" (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)])
(lazy-require ["../../../../../org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory.rkt" (DropCellPositionHistory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./RTSFormInput.rkt"))

(define BuildingRTSFormInput%
  (class RTSFormInput%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.form.BuildingRTSFormInput")
    (inherit/super jm_process_1)
    (field [f_isUnitProducer #f])
    (field [f_buildOnPathGameNotificationEvent JR.null])
    (field [f_spotTakenGameNotificationEvent JR.null])
    (field [f_selectBuildSpotGameNotificationEvent JR.null])
    (field [f_roadCollisionGameNotificationEvent JR.null])
    (field [f_noMoneyGameNotificationEvent JR.null])
    (field [f_buildingCollisionGameNotificationEvent JR.null])
    (field [f_structureToCloseCollisionGameNotificationEvent JR.null])
    (field [f_buildingGameNotificationEvent JR.null])
    (field [f_mapEdgeGameNotificationEvent JR.null])
    (field [f_dropCellPositionHistory JR.null])
    (define/override (jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
    (let ([_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null])
      (let/ec jreturn
        (super jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
        (set! _geographicMapCompositeInterface _allBinaryGameLayerManager)
        (set! _geographicMapInterface (vector-ref (JR.send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
        (JR.send (JR.get-field f_buildOnPathGameNotificationEvent this) jm_setBasicColorP_1 (JR.send _geographicMapInterface jm_getForegroundBasicColor_0))
        (JR.send (JR.get-field f_spotTakenGameNotificationEvent this) jm_setBasicColorP_1 (JR.send _geographicMapInterface jm_getForegroundBasicColor_0))
        (JR.send (JR.get-field f_selectBuildSpotGameNotificationEvent this) jm_setBasicColorP_1 (JR.send _geographicMapInterface jm_getForegroundBasicColor_0))
        (JR.send (JR.get-field f_roadCollisionGameNotificationEvent this) jm_setBasicColorP_1 (JR.send _geographicMapInterface jm_getForegroundBasicColor_0))
        (JR.send (JR.get-field f_noMoneyGameNotificationEvent this) jm_setBasicColorP_1 (JR.send _geographicMapInterface jm_getForegroundBasicColor_0))
        (JR.send (JR.get-field f_buildingCollisionGameNotificationEvent this) jm_setBasicColorP_1 (JR.send _geographicMapInterface jm_getForegroundBasicColor_0))
        (JR.send (JR.get-field f_structureToCloseCollisionGameNotificationEvent this) jm_setBasicColorP_1 (JR.send _geographicMapInterface jm_getForegroundBasicColor_0))
        (JR.send (JR.get-field f_buildingGameNotificationEvent this) jm_setBasicColorP_1 (JR.send _geographicMapInterface jm_getForegroundBasicColor_0))
        (JR.send (JR.get-field f_mapEdgeGameNotificationEvent this) jm_setBasicColorP_1 (JR.send _geographicMapInterface jm_getForegroundBasicColor_0)))))
    (define/override (jm_processGameSpecific_5 _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _itemIndex)
    (let ()
      (let/ec jreturn
        (super jm_process_1 _layerManager)
        (JR.send this jm_buildFromMotionInput_4 _rtsPlayerLayerInterface _layerManager _item _itemIndex))))
    (define/public (jm_isPositionBlocked_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_dropCellPositionHistory this) jm_isCellPositionWithDrop_1 (JR.send this jm_getSelectedGeographicCellPosition_0))))))
    (define/public (jm_isDemoLocked_1 _item)
    (let ([_factoryItem JR.null][_layerInterfaceFactoryInterface JR.null])
      (let/ec jreturn
        (set! _factoryItem _item)
        (set! _layerInterfaceFactoryInterface (JR.send _factoryItem jm_getLayerInterfaceFactoryInterface_0))
        (if (and (JR.send (LockedUtil.jm_getInstance_0) jm_isLocked_0) (JR.send _layerInterfaceFactoryInterface jm_isDemoLocked_0))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_buildFromMotionInput_4 _rtsPlayerLayerInterface _layerManager _item _itemIndex)
    (let ([_commonStrings JR.null][_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null][_geographicMapCellPosition JR.null][_geographicMapCellType JR.null][_raceTrackGeographicMapCellTypeFactory JR.null][_positionedLayer JR.null][_cellPoint JR.null][_rtsLayer JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START _commonStrings) this "buildFromMotionInput")
        (when (JR.null? _layerManager)
            (begin
            (raise (JR.newException "RuntimeException"))))
        (set! _geographicMapCompositeInterface _layerManager)
        (set! _geographicMapInterface (vector-ref (JR.send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
        (when (JR.send this jm_isDemoLocked_1 _item)
            (begin
            (JR.send _rtsPlayerLayerInterface jm_add_1 (ErrorSound.jm_getInstance_0))
            (JR.send (LockedFeatureNotificationUtil.jm_getInstance_0) jm_fireWithColor_1 (JR.send _geographicMapInterface jm_getForegroundBasicColor_0))
            (jreturn (void))))
        (set! _geographicMapCellPosition (JR.send this jm_getSelectedGeographicCellPosition_0))
        (if (not (eq? _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (begin
            (if (not (JR.send this jm_isPositionBlocked_0))
                (begin
                (set! _geographicMapCellType (JR.send _geographicMapInterface jm_getCellTypeAt_1 _geographicMapCellPosition))
                (set! _raceTrackGeographicMapCellTypeFactory (JR.send _geographicMapInterface jm_getGeographicMapCellTypeFactory_0))
                (if (not (JR.send _raceTrackGeographicMapCellTypeFactory jm_isPath_1 _geographicMapCellType))
                    (begin
                    (if (eq? (vector-ref (JR.get-field f_newUnconstructedRTSLayerInterfaceArray this) _itemIndex) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
                        (begin
                        (vector-set! (JR.get-field f_newUnconstructedRTSLayerInterfaceArray this) _itemIndex (JR.send this jm_getInstance_3 _layerManager _item _geographicMapCellPosition)))
                        (begin
                        (set! _positionedLayer (vector-ref (JR.get-field f_newUnconstructedRTSLayerInterfaceArray this) _itemIndex))
                        (set! _cellPoint (JR.send _geographicMapCellPosition jm_getPoint_0))
                        (JR.send _positionedLayer jm_setPosition_3 (JR.send _cellPoint jm_getX_0) (JR.send _cellPoint jm_getY_0) (JR.send _cellPoint jm_getZ_0))
                        (JR.send (JR.get-field f_geographicMapCellPositionAreaBase _positionedLayer) jm_update_1 _geographicMapInterface)))
                    (set! _rtsLayer (vector-ref (JR.get-field f_newUnconstructedRTSLayerInterfaceArray this) _itemIndex))
                    (JR.send this jm_attemptBuild_4 _rtsPlayerLayerInterface _layerManager _rtsLayer _itemIndex))
                    (begin
                    (JR.send _rtsPlayerLayerInterface jm_add_1 (ErrorSound.jm_getInstance_0))
                    (when (not (JR.send _rtsPlayerLayerInterface jm_implmentsArtificialIntelligenceCompositeInterface_0))
                        (begin
                        (JR.send (GameNotificationEventHandler.jm_getInstance_0) jm_fireEvent_1 (JR.get-field f_buildOnPathGameNotificationEvent this)))))))
                (begin
                (JR.send _rtsPlayerLayerInterface jm_add_1 (ErrorSound.jm_getInstance_0))
                (when (not (JR.send _rtsPlayerLayerInterface jm_implmentsArtificialIntelligenceCompositeInterface_0))
                    (begin
                    (JR.send (GameNotificationEventHandler.jm_getInstance_0) jm_fireEvent_1 (JR.get-field f_spotTakenGameNotificationEvent this)))))))
            (begin
            (JR.send _rtsPlayerLayerInterface jm_add_1 (ErrorSound.jm_getInstance_0))
            (when (not (JR.send _rtsPlayerLayerInterface jm_implmentsArtificialIntelligenceCompositeInterface_0))
                (begin
                (JR.send (GameNotificationEventHandler.jm_getInstance_0) jm_fireEvent_1 (JR.get-field f_selectBuildSpotGameNotificationEvent this)))))))))
    (define/public (jm_attemptBuild_4 _rtsPlayerLayerInterface _layerManager _layerInterface _itemIndex)
    (let ([_geographicMapCellPositionArea JR.null][_occupyList JR.null][_geographicMapCellType JR.null][_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null][_raceTrackGeographicMapCellTypeFactory JR.null][_index JR.null][_cost JR.null][_capital JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Layer: ") jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 _layerInterface)) jm_toString_0) this "attemptBuild")
        (set! _geographicMapCellPositionArea (JR.get-field f_geographicMapCellPositionAreaBase _layerInterface))
        (set! _occupyList (JR.send _geographicMapCellPositionArea jm_getOccupyingGeographicMapCellPositionList_0))
        (when (not (JR.send this jm_isBuildAttemptValid_2 _rtsPlayerLayerInterface _layerInterface))
            (begin
            (jreturn #f)))
        (set! _geographicMapCellType JR.null)
        (begin
            (set! _index (JR.i32 (- (JR.send _occupyList jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _geographicMapCompositeInterface _layerManager)
            (set! _geographicMapInterface (vector-ref (JR.send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
            (set! _geographicMapCellType (JR.send _geographicMapInterface jm_getCellTypeAt_1 (JR.send _occupyList jm_get_1 _index)))
            (set! _raceTrackGeographicMapCellTypeFactory (JR.send _geographicMapInterface jm_getGeographicMapCellTypeFactory_0))
            (when (JR.send _raceTrackGeographicMapCellTypeFactory jm_isPath_1 _geographicMapCellType)
                (begin
                (JR.send _rtsPlayerLayerInterface jm_add_1 (ErrorSound.jm_getInstance_0))
                (when (not (JR.send _rtsPlayerLayerInterface jm_implmentsArtificialIntelligenceCompositeInterface_0))
                    (begin
                    (JR.send (GameNotificationEventHandler.jm_getInstance_0) jm_fireEvent_1 (JR.get-field f_roadCollisionGameNotificationEvent this))))
                (jreturn #f))))
                (set! _index (JR.i32 (- _index 1))) (jloop)))))
        (set! _cost (JR.send _layerInterface jm_getCost_0))
        (set! _capital (JR.send _rtsPlayerLayerInterface jm_getCapital_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "Trying to Build: ")
        (JR.send _stringBuffer jm_append_1 (JR.send _layerInterface jm_getName_0))
        (JR.send _stringBuffer jm_append_1 " for: $")
        (JR.send _stringBuffer jm_appendint_1 _cost)
        (JR.send _stringBuffer jm_append_1 " with ")
        (JR.send _stringBuffer jm_appendint_1 (JR.send _capital jm_getTotalMoney_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "attemptBuild")
        (if (<= _cost (JR.send _capital jm_getTotalMoney_0))
            (begin
            (JR.send _layerInterface jm_construct_1 _rtsPlayerLayerInterface)
            (vector-set! (JR.get-field f_newUnconstructedRTSLayerInterfaceArray this) _itemIndex (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
            (JR.send _capital jm_removeMoney_1 _cost)
            (JR.send this jm_add_3 _rtsPlayerLayerInterface _layerManager _layerInterface)
            (jreturn #t))
            (begin
            (JR.send _rtsPlayerLayerInterface jm_add_1 (ErrorSound.jm_getInstance_0))
            (when (not (JR.send _rtsPlayerLayerInterface jm_implmentsArtificialIntelligenceCompositeInterface_0))
                (begin
                (JR.send (GameNotificationEventHandler.jm_getInstance_0) jm_fireEvent_1 (JR.get-field f_noMoneyGameNotificationEvent this))))
            (jreturn #f))))))
    (define/public (jm_isBuildAttemptValid_2 _rtsPlayerLayerInterface _layerInterface)
    (let ([_geographicMapCellPositionArea JR.null][_occupyList JR.null])
      (let/ec jreturn
        (set! _geographicMapCellPositionArea (JR.get-field f_geographicMapCellPositionAreaBase _layerInterface))
        (set! _occupyList (JR.send _geographicMapCellPositionArea jm_getOccupyingGeographicMapCellPositionList_0))
        (when (JR.send (JR.get-field f_dropCellPositionHistory this) jm_anyCellPositionWithDrop_1 _occupyList)
            (begin
            (JR.send _rtsPlayerLayerInterface jm_add_1 (ErrorSound.jm_getInstance_0))
            (when (not (JR.send _rtsPlayerLayerInterface jm_implmentsArtificialIntelligenceCompositeInterface_0))
                (begin
                (JR.send (GameNotificationEventHandler.jm_getInstance_0) jm_fireEvent_1 (JR.get-field f_buildingCollisionGameNotificationEvent this))))
            (jreturn #f)))
        (if (and (JR.get-field f_isUnitProducer this) (JR.send (JR.get-field f_dropCellPositionHistory this) jm_anyCellPositionWithDrop_1 (JR.send _geographicMapCellPositionArea jm_getSurroundingGeographicMapCellPositionList_0)))
            (begin
            (JR.send _rtsPlayerLayerInterface jm_add_1 (ErrorSound.jm_getInstance_0))
            (when (not (JR.send _rtsPlayerLayerInterface jm_implmentsArtificialIntelligenceCompositeInterface_0))
                (begin
                (JR.send (GameNotificationEventHandler.jm_getInstance_0) jm_fireEvent_1 (JR.get-field f_structureToCloseCollisionGameNotificationEvent this))))
            (jreturn #f))
            (begin
            (when (JR.send this jm_isSurroundingCellsOffMap_1 _layerInterface)
                (begin
                (JR.send _rtsPlayerLayerInterface jm_add_1 (ErrorSound.jm_getInstance_0))
                (when (not (JR.send _rtsPlayerLayerInterface jm_implmentsArtificialIntelligenceCompositeInterface_0))
                    (begin
                    (JR.send (GameNotificationEventHandler.jm_getInstance_0) jm_fireEvent_1 (JR.get-field f_mapEdgeGameNotificationEvent this))))
                (jreturn #f)))))
        (jreturn #t))))
    (define/public (jm_add_3 _rtsPlayerLayerInterface _layerManager _layerInterface)
    (let ([_geographicMapCellPositionArea JR.null][_occupyList JR.null][_rtsPlayerGameInput JR.null])
      (let/ec jreturn
        (set! _geographicMapCellPositionArea (JR.get-field f_geographicMapCellPositionAreaBase _layerInterface))
        (set! _occupyList (JR.send _geographicMapCellPositionArea jm_getOccupyingGeographicMapCellPositionList_0))
        (JR.send (JR.get-field f_dropCellPositionHistory this) jm_addAll_2 _occupyList _layerInterface)
        (set! _rtsPlayerGameInput (JR.send _rtsPlayerLayerInterface jm_getPlayerGameInput_0))
        (JR.send _rtsPlayerGameInput jm_setSelectedRTSLayer_2 _layerInterface (JR.send this jm_getSelectedGeographicCellPosition_0))
        (JR.send _layerManager jm_append_1 _layerInterface)
        (JR.send _rtsPlayerLayerInterface jm_add_1 (BuildingSound.jm_getInstance_0))
        (when (not (JR.send _rtsPlayerLayerInterface jm_implmentsArtificialIntelligenceCompositeInterface_0))
            (begin
            (JR.send (GameNotificationEventHandler.jm_getInstance_0) jm_fireEvent_1 (JR.get-field f_buildingGameNotificationEvent this)))))))
    (define/public (jm_isSurroundingCellsOffMap_1 _layerInterface)
    (let ([_geographicMapCellPositionArea JR.null][_occupyList JR.null][_surroundList JR.null][_occupySize JR.null][_surroundSize JR.null][_stringBuffer JR.null][_isSurroundOffMap JR.null])
      (let/ec jreturn
        (set! _geographicMapCellPositionArea (JR.get-field f_geographicMapCellPositionAreaBase _layerInterface))
        (set! _occupyList (JR.send _geographicMapCellPositionArea jm_getOccupyingGeographicMapCellPositionList_0))
        (set! _surroundList (JR.send _geographicMapCellPositionArea jm_getSurroundingGeographicMapCellPositionList_0))
        (set! _occupySize (JR.send _occupyList jm_size_0))
        (set! _surroundSize (JR.send _surroundList jm_size_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "occupySize: ")
        (JR.send _stringBuffer jm_appendint_1 _occupySize)
        (JR.send _stringBuffer jm_append_1 " surroundSize: ")
        (JR.send _stringBuffer jm_appendint_1 _surroundSize)
        (JR.send _stringBuffer jm_append_1 " surroundList: ")
        (JR.send _stringBuffer jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 _surroundList))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "isSurroundingCellsOffMap")
        (set! _isSurroundOffMap #f)
        (if (and (= _occupySize 1) (not (= _surroundSize 8)))
            (begin
            (set! _isSurroundOffMap #t))
            (when (and (= _occupySize 4) (not (= _surroundSize 12)))
            (begin
            (set! _isSurroundOffMap #t))))
        (if (or (= _occupySize 0) _isSurroundOffMap)
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))))
(define (BuildingRTSFormInput.jclassValue) BuildingRTSFormInput%)
(JR.registerType "BuildingRTSFormInput" BuildingRTSFormInput%)

(JR.registerClass! BuildingRTSFormInput% RTSFormInput% #f)

(define (BuildingRTSFormInput.jinit_2 this _groupInterface _isUnitProducer)
  (RTSFormInput.jinit_1 this _groupInterface)
    
    
    
    
    
    
    
    
    
    
    (set-field! f_dropCellPositionHistory this (DropCellPositionHistory.jm_getInstance_0))
    (let ([_smallIntegerSingletonFactory JR.null][_basicColorFactory JR.null])
      (let/ec jreturn
        (void)
        (JR.set-field! f_isUnitProducer this _isUnitProducer)
        (set! _smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
        (set! _basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (JR.set-field! f_buildOnPathGameNotificationEvent this (GameNotificationEvent.jnew_5 this (JR.get-field f_BUILD_ON_PATH (RTSGameStrings.jm_getInstance_0)) (JR.send _smallIntegerSingletonFactory jm_getAt_1 2) (JR.get-field f_PINK _basicColorFactory) (JR.get-field f_FALSE (BooleanFactory.jm_getInstance_0))))
        (JR.set-field! f_spotTakenGameNotificationEvent this (GameNotificationEvent.jnew_5 this (JR.get-field f_SPOT_TAKEN (RTSGameStrings.jm_getInstance_0)) (JR.send _smallIntegerSingletonFactory jm_getAt_1 2) (JR.get-field f_PINK _basicColorFactory) (JR.get-field f_FALSE (BooleanFactory.jm_getInstance_0))))
        (JR.set-field! f_selectBuildSpotGameNotificationEvent this (GameNotificationEvent.jnew_5 this (JR.get-field f_SELECT_BUILD_SPOT (RTSGameStrings.jm_getInstance_0)) (JR.send _smallIntegerSingletonFactory jm_getAt_1 2) (JR.get-field f_PINK _basicColorFactory) (JR.get-field f_FALSE (BooleanFactory.jm_getInstance_0))))
        (JR.set-field! f_roadCollisionGameNotificationEvent this (GameNotificationEvent.jnew_5 this (JR.get-field f_ROAD_COLLISION (RTSGameStrings.jm_getInstance_0)) (JR.send _smallIntegerSingletonFactory jm_getAt_1 2) (JR.get-field f_PINK _basicColorFactory) (JR.get-field f_FALSE (BooleanFactory.jm_getInstance_0))))
        (JR.set-field! f_noMoneyGameNotificationEvent this (GameNotificationEvent.jnew_5 this (JR.get-field f_NO_MONEY (RTSGameStrings.jm_getInstance_0)) (JR.send _smallIntegerSingletonFactory jm_getAt_1 2) (JR.get-field f_PINK _basicColorFactory) (JR.get-field f_FALSE (BooleanFactory.jm_getInstance_0))))
        (JR.set-field! f_buildingCollisionGameNotificationEvent this (GameNotificationEvent.jnew_5 this (JR.get-field f_BUILDING_COLLISION (RTSGameStrings.jm_getInstance_0)) (JR.send _smallIntegerSingletonFactory jm_getAt_1 2) (JR.get-field f_PINK _basicColorFactory) (JR.get-field f_FALSE (BooleanFactory.jm_getInstance_0))))
        (JR.set-field! f_structureToCloseCollisionGameNotificationEvent this (GameNotificationEvent.jnew_5 this (JR.get-field f_STRUCTURE_TO_CLOSE (RTSGameStrings.jm_getInstance_0)) (JR.send _smallIntegerSingletonFactory jm_getAt_1 2) (JR.get-field f_PINK _basicColorFactory) (JR.get-field f_FALSE (BooleanFactory.jm_getInstance_0))))
        (JR.set-field! f_buildingGameNotificationEvent this (GameNotificationEvent.jnew_5 this (JR.get-field f_BUILDING (RTSGameStrings.jm_getInstance_0)) (JR.send _smallIntegerSingletonFactory jm_getAt_1 2) (JR.get-field f_PINK _basicColorFactory) (JR.get-field f_FALSE (BooleanFactory.jm_getInstance_0))))
        (JR.set-field! f_mapEdgeGameNotificationEvent this (GameNotificationEvent.jnew_5 this (JR.get-field f_MAP_EDGE (RTSGameStrings.jm_getInstance_0)) (JR.send _smallIntegerSingletonFactory jm_getAt_1 2) (JR.get-field f_PINK _basicColorFactory) (JR.get-field f_FALSE (BooleanFactory.jm_getInstance_0)))))))
(define (BuildingRTSFormInput.jnew_2 _groupInterface _isUnitProducer)
  (JR.clinitChain RTSFormInput%)
  (define this (new BuildingRTSFormInput% [jclass "BuildingRTSFormInput"]))
  (BuildingRTSFormInput.jinit_2 this _groupInterface _isUnitProducer)
  this)



