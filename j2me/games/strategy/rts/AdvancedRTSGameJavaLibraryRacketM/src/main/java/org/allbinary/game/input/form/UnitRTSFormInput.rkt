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
  "../../../../../java/lang/Integer.rkt"
  "./RTSFormInput.rkt")
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/RTSGameStrings.rkt" (RTSGameStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/waypoint/WorkWaypoint.rkt" (WorkWaypoint.jstatic_ID)])
(lazy-require ["../../../../../org/allbinary/media/audio/BuildingSound.rkt" (BuildingSound.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/java/bool/BooleanFactory.rkt" (BooleanFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/hud/event/GameNotificationEvent.rkt" (GameNotificationEvent.jnew_5)])
(lazy-require ["../../../../../org/allbinary/game/layer/hud/event/GameNotificationEventHandler.rkt" (GameNotificationEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.rkt" (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/layer/Layer.rkt" (Layer.jstatic_ID)])
(lazy-require ["../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/audio/ErrorSound.rkt" (ErrorSound.jm_getInstance_0)])
(lazy-require ["./AssignWaypointsUtil.rkt" (AssignWaypointsUtil.jm_getInstance_0)])
(lazy-require ["./PlayersSingletonFactory.rkt" (PlayersSingletonFactory.jstatic_total)])
(provide (all-defined-out))
(provide (all-from-out "./RTSFormInput.rkt"))

(define UnitRTSFormInput%
  (class RTSFormInput%
    (super-new)
    (inherit/super jm_process_1)
    (field [f_noMoneyGameNotificationEvent JR.null])
    (field [f_newUnitGameNotificationEvent JR.null])
    (define/override (jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
    (let ([_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null])
      (let/ec jreturn
        (super jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
        (set! _geographicMapCompositeInterface _allBinaryGameLayerManager)
        (set! _geographicMapInterface (vector-ref (send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
        (send (get-field f_noMoneyGameNotificationEvent this) jm_setBasicColorP_1 (send _geographicMapInterface jm_getForegroundBasicColor_0))
        (send (get-field f_newUnitGameNotificationEvent this) jm_setBasicColorP_1 (send _geographicMapInterface jm_getForegroundBasicColor_0)))))
    (define/override (jm_processGameSpecific_5 _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _itemIndex)
    (let ([_associatedRtsLayer2 JR.null][_geographicMapCellPositionArea JR.null][_geographicMapCellPosition JR.null][_selectedCellPoint JR.null][_positionedLayer JR.null][_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null][_cellPoint JR.null][_rtsLayer JR.null])
      (let/ec jreturn
        (super jm_process_1 _layerManager)
        (set! _associatedRtsLayer2 _associatedRtsLayer)
        (set! _geographicMapCellPositionArea (get-field f_geographicMapCellPositionAreaBase _associatedRtsLayer2))
        (set! _geographicMapCellPosition (send _geographicMapCellPositionArea jm_getNextSurroundingGeographicMapCellPosition_0))
        (JR.className (send this jm_getHashtable_0))
        (JR.className (send this jm_getHashtable_0))
        (if (eq? (vector-ref (get-field f_newUnconstructedRTSLayerInterfaceArray this) _itemIndex) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
            (begin
            (vector-set! (get-field f_newUnconstructedRTSLayerInterfaceArray this) _itemIndex (send this jm_getInstance_3 _layerManager _item _geographicMapCellPosition)))
            (begin
            (set! _selectedCellPoint (send _geographicMapCellPosition jm_getPoint_0))
            (set! _positionedLayer (vector-ref (get-field f_newUnconstructedRTSLayerInterfaceArray this) _itemIndex))
            (send _positionedLayer jm_setPosition_3 (send _selectedCellPoint jm_getX_0) (send _selectedCellPoint jm_getY_0) (send _positionedLayer jm_getZP_0))
            (set! _geographicMapCompositeInterface (get-field f_allBinaryGameLayerManagerP _positionedLayer))
            (set! _geographicMapInterface (vector-ref (send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
            (JR.className (get-field f_geographicMapCellPositionAreaBase _positionedLayer))))
        (set! _cellPoint (send _geographicMapCellPosition jm_getMidPoint_0))
        (set! _rtsLayer (vector-ref (get-field f_newUnconstructedRTSLayerInterfaceArray this) _itemIndex))
        (send _rtsLayer jm_setPosition_3 (JR.i32 (- (send _cellPoint jm_getX_0) (send _rtsLayer jm_getHalfWidth_0))) (JR.i32 (- (send _cellPoint jm_getY_0) (send _rtsLayer jm_getHalfHeight_0))) (send _rtsLayer jm_getZP_0))
        (send this jm_attemptBuild_5 _associatedRtsLayer2 _rtsPlayerLayerInterface _layerManager _rtsLayer _itemIndex))))
    (define/public (jm_attemptBuild_5 _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _layerInterface _itemIndex)
    (let ([_cost JR.null][_capital JR.null][_stringBuffer JR.null][_advancedRTSPlayerLayerInterface JR.null][_advancedPlayerOwnedRTSLayers JR.null])
      (let/ec jreturn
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
            (send _rtsPlayerLayerInterface jm_add_1 (BuildingSound.jm_getInstance_0))
            (send _capital jm_removeMoney_1 _cost)
            (send (AssignWaypointsUtil.jm_getInstance_0) jm_set_2 _layerInterface _associatedRtsLayer)
            (send _layerManager jm_appendAt_2 _layerInterface (PlayersSingletonFactory.jstatic_total))
            (set! _advancedRTSPlayerLayerInterface _rtsPlayerLayerInterface)
            (set! _advancedPlayerOwnedRTSLayers (send _advancedRTSPlayerLayerInterface jm_getAdvancedPlayerOwnedRTSLayers_0))
            (send _advancedPlayerOwnedRTSLayers jm_addUnit_1 _layerInterface)
            (when (not (send _rtsPlayerLayerInterface jm_implmentsArtificialIntelligenceCompositeInterface_0))
                (begin
                (send (GameNotificationEventHandler.jm_getInstance_0) jm_fireEvent_1 (get-field f_newUnitGameNotificationEvent this)))))
            (begin
            (send _rtsPlayerLayerInterface jm_add_1 (ErrorSound.jm_getInstance_0))
            (when (not (send _rtsPlayerLayerInterface jm_implmentsArtificialIntelligenceCompositeInterface_0))
                (begin
                (send (GameNotificationEventHandler.jm_getInstance_0) jm_fireEvent_1 (get-field f_noMoneyGameNotificationEvent this)))))))))))
(define (UnitRTSFormInput.jclassValue) UnitRTSFormInput%)

(JR.registerClass! UnitRTSFormInput% RTSFormInput% #f)

(define UnitRTSFormInput.jcell_DECAL_ID 'jnone)
(define (UnitRTSFormInput.jstatic_DECAL_ID)
  (JR.clinitChain RTSFormInput%)
  (when (eq? UnitRTSFormInput.jcell_DECAL_ID 'jnone) (set! UnitRTSFormInput.jcell_DECAL_ID (send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 23)))
  UnitRTSFormInput.jcell_DECAL_ID)
(define (UnitRTSFormInput.jsetstatic_DECAL_ID value)
  (JR.clinitChain RTSFormInput%) (set! UnitRTSFormInput.jcell_DECAL_ID value))

(define (UnitRTSFormInput.jinit_1 this _groupInterface)
  (RTSFormInput.jinit_1 this _groupInterface)
    
    
    (let ([_smallIntegerSingletonFactory JR.null][_basicColorFactory JR.null])
      (let/ec jreturn
        (void)
        (set! _smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
        (set! _basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (set-field! f_noMoneyGameNotificationEvent this (GameNotificationEvent.jnew_5 this (get-field f_NO_MONEY (RTSGameStrings.jm_getInstance_0)) (send _smallIntegerSingletonFactory jm_getAt_1 2) (get-field f_WHITE _basicColorFactory) (get-field f_FALSE (BooleanFactory.jm_getInstance_0))))
        (set-field! f_newUnitGameNotificationEvent this (GameNotificationEvent.jnew_5 this (get-field f_NEW_UNIT (RTSGameStrings.jm_getInstance_0)) (send _smallIntegerSingletonFactory jm_getAt_1 2) (get-field f_WHITE _basicColorFactory) (get-field f_FALSE (BooleanFactory.jm_getInstance_0))))
        (JR.className (send this jm_getHashtable_0)))))
(define (UnitRTSFormInput.jnew_1 _groupInterface)
  (JR.clinitChain RTSFormInput%)
  (define this (new UnitRTSFormInput% [jclass "UnitRTSFormInput"]))
  (UnitRTSFormInput.jinit_1 this _groupInterface)
  this)



