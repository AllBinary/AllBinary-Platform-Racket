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
;; package org.allbinary.game.input.form

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./RTSFormInput.rkt")
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/RTSGameStrings.rkt" (RTSGameStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/RTSLayerEvent.rkt" (RTSLayerEvent.jnew_1)])
(lazy-require ["../../../../../org/allbinary/game/layer/RTSLayerUtil.rkt" (RTSLayerUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/waypoint/WaypointCellPositionHistory.rkt" (WaypointCellPositionHistory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/waypoint/event/WaypointEventHandlerFactory.rkt" (WaypointEventHandlerFactory.jm_getInstance_1)])
(lazy-require ["../../../../../org/allbinary/logic/java/bool/BooleanFactory.rkt" (BooleanFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/NullPathFindingLayer.rkt" (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER)])
(lazy-require ["../../../../../org/allbinary/game/layer/NullRTSLayer.rkt" (NullRTSLayer.jstatic_NULL_RTS_LAYER)])
(lazy-require ["../../../../../org/allbinary/game/layer/hud/event/GameNotificationEvent.rkt" (GameNotificationEvent.jnew_5)])
(lazy-require ["../../../../../org/allbinary/game/layer/hud/event/GameNotificationEventHandler.rkt" (GameNotificationEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.rkt" (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/layer/Layer.rkt" (Layer.jstatic_ID)])
(lazy-require ["../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/audio/ErrorSound.rkt" (ErrorSound.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory.rkt" (DropCellPositionHistory.jm_getInstance_0)])
(lazy-require ["./PrimaryWaypointHelper.rkt" (PrimaryWaypointHelper.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./RTSFormInput.rkt"))

(define WaypointRTSFormInput%
  (class RTSFormInput%
    (super-new)
    (inherit/super jm_process_1)
    (field [f_WAYPOINT_EVENT JR.null])
    (field [f_dragToSpotGameNotificationEvent JR.null])
    (field [f_spotTakenGameNotificationEvent JR.null])
    (field [f_buildingCollisionGameNotificationEvent JR.null])
    (field [f_roadCollisionGameNotificationEvent JR.null])
    (field [f_newWaypointGameNotificationEvent JR.null])
    (field [f_noMoneyGameNotificationEvent JR.null])
    (field [f_isPrimaryWaypointCreator #f])
    (field [f_stickyAssociatedRtsLayer JR.null])
    (define/override (jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
    (let ([_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null])
      (let/ec jreturn
        (super jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
        (set! _geographicMapCompositeInterface _allBinaryGameLayerManager)
        (set! _geographicMapInterface (vector-ref (send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
        (send (get-field f_dragToSpotGameNotificationEvent this) jm_setBasicColorP_1 (send _geographicMapInterface jm_getForegroundBasicColor_0))
        (send (get-field f_spotTakenGameNotificationEvent this) jm_setBasicColorP_1 (send _geographicMapInterface jm_getForegroundBasicColor_0))
        (send (get-field f_buildingCollisionGameNotificationEvent this) jm_setBasicColorP_1 (send _geographicMapInterface jm_getForegroundBasicColor_0))
        (send (get-field f_roadCollisionGameNotificationEvent this) jm_setBasicColorP_1 (send _geographicMapInterface jm_getForegroundBasicColor_0))
        (send (get-field f_newWaypointGameNotificationEvent this) jm_setBasicColorP_1 (send _geographicMapInterface jm_getForegroundBasicColor_0))
        (send (get-field f_noMoneyGameNotificationEvent this) jm_setBasicColorP_1 (send _geographicMapInterface jm_getForegroundBasicColor_0)))))
    (define/override (jm_processAtPoint_4 _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _point)
    (let ([_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null][_allBinaryTiledLayer JR.null][_x JR.null][_y JR.null][_geographicMapCellPosition JR.null])
      (let/ec jreturn
        (super jm_process_1 _layerManager)
        (if (or (send this jm_isStickyItemSelected_0) (eq? _associatedRtsLayer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (begin
            (if (and (send this jm_isStickyItemSelected_0) (eq? _associatedRtsLayer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
                (begin
                (set! _geographicMapCompositeInterface _layerManager)
                (set! _geographicMapInterface (vector-ref (send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
                (set! _allBinaryTiledLayer (send _geographicMapInterface jm_getAllBinaryTiledLayer_0))
                (set! _x (JR.i32 (+ (send _point jm_getX_0) (send _allBinaryTiledLayer jm_getXP_0))))
                (set! _y (JR.i32 (+ (send _point jm_getY_0) (send _allBinaryTiledLayer jm_getYP_0))))
                (set! _geographicMapCellPosition (send _geographicMapInterface jm_getCellPositionAtXY_2 _x _y))
                (send this jm_processCellPosition_3 _rtsPlayerLayerInterface _layerManager _geographicMapCellPosition))
                (begin
                (when (not (send _rtsPlayerLayerInterface jm_implmentsArtificialIntelligenceCompositeInterface_0))
                    (begin
                    (send (GameNotificationEventHandler.jm_getInstance_0) jm_fireEvent_1 (get-field f_dragToSpotGameNotificationEvent this)))))))
            (begin
            (when (not (send _rtsPlayerLayerInterface jm_implmentsArtificialIntelligenceCompositeInterface_0))
                (begin
                (send (GameNotificationEventHandler.jm_getInstance_0) jm_fireEvent_1 (get-field f_spotTakenGameNotificationEvent this)))))))))
    (define/public (jm_processCellPosition_3 _rtsPlayerLayerInterface _layerManager _geographicMapCellPosition)
    (let ([_itemIndex JR.null][_cellPoint JR.null][_rtsLayer JR.null][_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null])
      (let/ec jreturn
        (set! _itemIndex (send this jm_getSelectedStickyItemIndex_0))
        (if (eq? (vector-ref (get-field f_newUnconstructedRTSLayerInterfaceArray this) _itemIndex) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
            (begin
            (vector-set! (get-field f_newUnconstructedRTSLayerInterfaceArray this) _itemIndex (send this jm_getInstance_3 _layerManager (send this jm_getSelectedStickyItem_0) _geographicMapCellPosition)))
            (begin
            (set! _cellPoint (send _geographicMapCellPosition jm_getPoint_0))
            (set! _rtsLayer (vector-ref (get-field f_newUnconstructedRTSLayerInterfaceArray this) _itemIndex))
            (send _rtsLayer jm_setPosition_3 (send _cellPoint jm_getX_0) (send _cellPoint jm_getY_0) (send _rtsLayer jm_getZP_0))
            (set! _geographicMapCompositeInterface (get-field f_allBinaryGameLayerManagerP _rtsLayer))
            (set! _geographicMapInterface (vector-ref (send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
            (JR.className (get-field f_geographicMapCellPositionAreaBase _rtsLayer))))
        (send this jm_attemptBuild_4 _rtsPlayerLayerInterface _layerManager (vector-ref (get-field f_newUnconstructedRTSLayerInterfaceArray this) _itemIndex) _itemIndex))))
    (define/override (jm_processStickyGameSpecific_5 _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index)
    (let ()
      (let/ec jreturn
        (JR.className (get-field f_logUtil this))
        (send this jm_setSelectedStickyItem_1 _item)
        (send this jm_setSelectedStickyItemIndex_1 _index)
        (send this jm_setStickyItemSelected_1 #t)
        (set-field! f_stickyAssociatedRtsLayer this _associatedRtsLayer)
        (JR.className (send this jm_getHashtable_0)))))
    (define/public (jm_attemptBuild_4 _rtsPlayerLayerInterface _layerManager _layerInterface _itemIndex)
    (let ([_geographicMapCellPositionArea JR.null][_list JR.null][_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null][_raceTrackGeographicMapCellTypeFactory JR.null][_geographicMapCellType JR.null][_index JR.null][_cost JR.null][_capital JR.null][_stringBuffer JR.null][_geographicMapCellPosition JR.null][_waypointLayer JR.null][_rtsPlayerGameInput JR.null][_advancedRTSPlayerLayerInterface JR.null][_waypointAvancedRTSGameLayer JR.null])
      (let/ec jreturn
        (JR.className (get-field f_logUtil this))
        (when (JR.null? _layerInterface)
            (begin
            (JR.className (get-field f_logUtil this))
            (jreturn #f)))
        (set! _geographicMapCellPositionArea (get-field f_geographicMapCellPositionAreaBase _layerInterface))
        (set! _list (send _geographicMapCellPositionArea jm_getOccupyingGeographicMapCellPositionList_0))
        (when (or (send (DropCellPositionHistory.jm_getInstance_0) jm_anyCellPositionWithDrop_1 _list) (send (WaypointCellPositionHistory.jm_getInstance_0) jm_anyCellPositionWithDrop_1 _list))
            (begin
            (send _rtsPlayerLayerInterface jm_add_1 (ErrorSound.jm_getInstance_0))
            (when (not (send _rtsPlayerLayerInterface jm_implmentsArtificialIntelligenceCompositeInterface_0))
                (begin
                (send (GameNotificationEventHandler.jm_getInstance_0) jm_fireEvent_1 (get-field f_buildingCollisionGameNotificationEvent this))))
            (jreturn #f)))
        (set! _geographicMapCompositeInterface _layerManager)
        (set! _geographicMapInterface (vector-ref (send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
        (set! _raceTrackGeographicMapCellTypeFactory (send _geographicMapInterface jm_getGeographicMapCellTypeFactory_0))
        (set! _geographicMapCellType JR.null)
        (begin
            (set! _index (send _list jm_size_0))
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (set! _geographicMapCellType (send _geographicMapInterface jm_getCellTypeAt_1 (send _list jm_get_1 _index)))
            (when (send _raceTrackGeographicMapCellTypeFactory jm_isPath_1 _geographicMapCellType)
                (begin
                (send _rtsPlayerLayerInterface jm_add_1 (ErrorSound.jm_getInstance_0))
                (when (not (send _rtsPlayerLayerInterface jm_implmentsArtificialIntelligenceCompositeInterface_0))
                    (begin
                    (send (GameNotificationEventHandler.jm_getInstance_0) jm_fireEvent_1 (get-field f_roadCollisionGameNotificationEvent this))))
                (jreturn #f)))) (jloop)))))
        (set! _cost (send _layerInterface jm_getCost_0))
        (set! _capital (send _rtsPlayerLayerInterface jm_getCapital_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (send _stringBuffer jm_append_1 "Trying to Build: ")
        (send _stringBuffer jm_append_1 (send _layerInterface jm_getName_0))
        (send _stringBuffer jm_append_1 " for: $")
        (send _stringBuffer jm_appendint_1 _cost)
        (send _stringBuffer jm_append_1 " with ")
        (send _stringBuffer jm_appendint_1 (send _capital jm_getTotalMoney_0))
        (JR.className (get-field f_logUtil this))
        (if (<= _cost (send _capital jm_getTotalMoney_0))
            (begin
            (send _layerInterface jm_construct_1 _rtsPlayerLayerInterface)
            (vector-set! (get-field f_newUnconstructedRTSLayerInterfaceArray this) _itemIndex (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
            (send _capital jm_removeMoney_1 _cost)
            (send (WaypointCellPositionHistory.jm_getInstance_0) jm_addList_2 _list _layerInterface)
            (set! _geographicMapCellPosition (send _geographicMapInterface jm_getCellPositionAtXY_2 (send _layerInterface jm_getXP_0) (send _layerInterface jm_getYP_0)))
            (set! _waypointLayer _layerInterface)
            (send this jm_addWayPoint_1 _waypointLayer)
            (set! _rtsPlayerGameInput (send _rtsPlayerLayerInterface jm_getPlayerGameInput_0))
            (send _rtsPlayerGameInput jm_setSelectedRTSLayer_2 _layerInterface _geographicMapCellPosition)
            (set! _advancedRTSPlayerLayerInterface _rtsPlayerLayerInterface)
            (JR.className (send _advancedRTSPlayerLayerInterface jm_getAdvancedPlayerOwnedRTSLayers_0))
            (send _layerManager jm_append_1 _layerInterface)
            (set! _waypointAvancedRTSGameLayer _waypointLayer)
            (send _rtsPlayerLayerInterface jm_add_1 (JR.className (JR.className (send _waypointAvancedRTSGameLayer jm_getWaypointBehavior_0))))
            (when (not (send _rtsPlayerLayerInterface jm_implmentsArtificialIntelligenceCompositeInterface_0))
                (begin
                (send (GameNotificationEventHandler.jm_getInstance_0) jm_fireEvent_1 (get-field f_newWaypointGameNotificationEvent this))))
            (jreturn #t))
            (begin
            (send _rtsPlayerLayerInterface jm_add_1 (ErrorSound.jm_getInstance_0))
            (when (not (send _rtsPlayerLayerInterface jm_implmentsArtificialIntelligenceCompositeInterface_0))
                (begin
                (send (GameNotificationEventHandler.jm_getInstance_0) jm_fireEvent_1 (get-field f_noMoneyGameNotificationEvent this))))
            (jreturn #f))))))
    (define/public (jm_addWayPoint_1 _layerInterface)
    (let ([_stickyAssociatedAdvandedRtsLayer JR.null][_list JR.null])
      (let/ec jreturn
        (set! _stickyAssociatedAdvandedRtsLayer (get-field f_stickyAssociatedRtsLayer this))
        (set! _list (JR.className (send _stickyAssociatedAdvandedRtsLayer jm_getWaypointBehavior_0)))
        (send (RTSLayerUtil.jm_getInstance_0) jm_destroyAndClear_1 _list)
        (send _list jm_add_1 _layerInterface)
        (when (get-field f_isPrimaryWaypointCreator this)
            (begin
            (send (PrimaryWaypointHelper.jm_getInstance_0) jm_setWaypointLayer_1 _layerInterface)))
        (send (get-field f_WAYPOINT_EVENT this) jm_setRtsLayer_1 _layerInterface)
        (send (WaypointEventHandlerFactory.jm_getInstance_1 (vector-ref (send _layerInterface jm_getGroupInterface_0) 0)) jm_fireEvent_1 (get-field f_WAYPOINT_EVENT this)))))))
(define (WaypointRTSFormInput.jclassValue) WaypointRTSFormInput%)

(JR.registerClass! WaypointRTSFormInput% RTSFormInput% #f)

(define (WaypointRTSFormInput.jinit_2 this _groupInterface _isPrimaryWaypointCreator)
  (RTSFormInput.jinit_1 this _groupInterface)
    (set-field! f_WAYPOINT_EVENT this (RTSLayerEvent.jnew_1 (NullRTSLayer.jstatic_NULL_RTS_LAYER)))
    
    
    
    
    
    
    
    (set-field! f_stickyAssociatedRtsLayer this (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER))
    (let ([_smallIntegerSingletonFactory JR.null][_basicColorFactory JR.null])
      (let/ec jreturn
        (void)
        (set-field! f_isPrimaryWaypointCreator this _isPrimaryWaypointCreator)
        (set! _smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
        (set! _basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (set-field! f_dragToSpotGameNotificationEvent this (GameNotificationEvent.jnew_5 this (get-field f_DRAG_TO_SPOT (RTSGameStrings.jm_getInstance_0)) (send _smallIntegerSingletonFactory jm_getAt_1 2) (get-field f_WHITE _basicColorFactory) (get-field f_FALSE (BooleanFactory.jm_getInstance_0))))
        (set-field! f_spotTakenGameNotificationEvent this (GameNotificationEvent.jnew_5 this (get-field f_SPOT_TAKEN (RTSGameStrings.jm_getInstance_0)) (send _smallIntegerSingletonFactory jm_getAt_1 2) (get-field f_WHITE _basicColorFactory) (get-field f_FALSE (BooleanFactory.jm_getInstance_0))))
        (set-field! f_buildingCollisionGameNotificationEvent this (GameNotificationEvent.jnew_5 this (get-field f_BUILDING_COLLISION (RTSGameStrings.jm_getInstance_0)) (send _smallIntegerSingletonFactory jm_getAt_1 2) (get-field f_WHITE _basicColorFactory) (get-field f_FALSE (BooleanFactory.jm_getInstance_0))))
        (set-field! f_roadCollisionGameNotificationEvent this (GameNotificationEvent.jnew_5 this (get-field f_ROAD_COLLISION (RTSGameStrings.jm_getInstance_0)) (send _smallIntegerSingletonFactory jm_getAt_1 2) (get-field f_WHITE _basicColorFactory) (get-field f_FALSE (BooleanFactory.jm_getInstance_0))))
        (set-field! f_newWaypointGameNotificationEvent this (GameNotificationEvent.jnew_5 this (get-field f_NEW_WAYPOINT (RTSGameStrings.jm_getInstance_0)) (send _smallIntegerSingletonFactory jm_getAt_1 2) (get-field f_WHITE _basicColorFactory) (get-field f_FALSE (BooleanFactory.jm_getInstance_0))))
        (set-field! f_noMoneyGameNotificationEvent this (GameNotificationEvent.jnew_5 this (get-field f_NO_MONEY (RTSGameStrings.jm_getInstance_0)) (send _smallIntegerSingletonFactory jm_getAt_1 2) (get-field f_WHITE _basicColorFactory) (get-field f_FALSE (BooleanFactory.jm_getInstance_0)))))))
(define (WaypointRTSFormInput.jnew_2 _groupInterface _isPrimaryWaypointCreator)
  (JR.clinitChain RTSFormInput%)
  (define this (new WaypointRTSFormInput% [jclass "WaypointRTSFormInput"]))
  (WaypointRTSFormInput.jinit_2 this _groupInterface _isPrimaryWaypointCreator)
  this)



