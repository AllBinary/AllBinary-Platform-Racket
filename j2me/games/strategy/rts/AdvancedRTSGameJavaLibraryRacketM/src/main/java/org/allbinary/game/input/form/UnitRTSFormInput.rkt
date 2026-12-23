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
    (define/override (jm_getClass_0) "org.allbinary.game.input.form.UnitRTSFormInput")
    (inherit/super jm_process_1)
    (field [f_noMoneyGameNotificationEvent JR.null])
    (field [f_newUnitGameNotificationEvent JR.null])
    (define/override (jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
    (let ([_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null])
      (let/ec jreturn
        (super jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
        (set! _geographicMapCompositeInterface _allBinaryGameLayerManager)
        (set! _geographicMapInterface (vector-ref (JR.send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
        (JR.send (JR.get-field f_noMoneyGameNotificationEvent this) jm_setBasicColorP_1 (JR.send _geographicMapInterface jm_getForegroundBasicColor_0))
        (JR.send (JR.get-field f_newUnitGameNotificationEvent this) jm_setBasicColorP_1 (JR.send _geographicMapInterface jm_getForegroundBasicColor_0)))))
    (define/override (jm_processGameSpecific_5 _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _itemIndex)
    (let ([_associatedRtsLayer2 JR.null][_geographicMapCellPositionArea JR.null][_geographicMapCellPosition JR.null][_selectedCellPoint JR.null][_positionedLayer JR.null][_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null][_cellPoint JR.null][_rtsLayer JR.null])
      (let/ec jreturn
        (super jm_process_1 _layerManager)
        (set! _associatedRtsLayer2 _associatedRtsLayer)
        (set! _geographicMapCellPositionArea (JR.get-field f_geographicMapCellPositionAreaBase _associatedRtsLayer2))
        (set! _geographicMapCellPosition (JR.send _geographicMapCellPositionArea jm_getNextSurroundingGeographicMapCellPosition_0))
        (JR.send (JR.send this jm_getHashtable_0) jm_put_2 (Layer.jstatic_ID) _associatedRtsLayer)
        (JR.send (JR.send this jm_getHashtable_0) jm_put_2 (UnitRTSFormInput.jstatic_DECAL_ID) (JR.send _rtsPlayerLayerInterface jm_getDecalBasicColor_0))
        (if (eq? (vector-ref (JR.get-field f_newUnconstructedRTSLayerInterfaceArray this) _itemIndex) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
            (begin
            (vector-set! (JR.get-field f_newUnconstructedRTSLayerInterfaceArray this) _itemIndex (JR.send this jm_getInstance_3 _layerManager _item _geographicMapCellPosition)))
            (begin
            (set! _selectedCellPoint (JR.send _geographicMapCellPosition jm_getPoint_0))
            (set! _positionedLayer (vector-ref (JR.get-field f_newUnconstructedRTSLayerInterfaceArray this) _itemIndex))
            (JR.send _positionedLayer jm_setPosition_3 (JR.send _selectedCellPoint jm_getX_0) (JR.send _selectedCellPoint jm_getY_0) (JR.send _positionedLayer jm_getZP_0))
            (set! _geographicMapCompositeInterface (JR.get-field f_allBinaryGameLayerManagerP _positionedLayer))
            (set! _geographicMapInterface (vector-ref (JR.send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
            (JR.send (JR.get-field f_geographicMapCellPositionAreaBase _positionedLayer) jm_update_1 _geographicMapInterface)))
        (set! _cellPoint (JR.send _geographicMapCellPosition jm_getMidPoint_0))
        (set! _rtsLayer (vector-ref (JR.get-field f_newUnconstructedRTSLayerInterfaceArray this) _itemIndex))
        (JR.send _rtsLayer jm_setPosition_3 (JR.i32 (- (JR.send _cellPoint jm_getX_0) (JR.send _rtsLayer jm_getHalfWidth_0))) (JR.i32 (- (JR.send _cellPoint jm_getY_0) (JR.send _rtsLayer jm_getHalfHeight_0))) (JR.send _rtsLayer jm_getZP_0))
        (JR.send this jm_attemptBuild_5 _associatedRtsLayer2 _rtsPlayerLayerInterface _layerManager _rtsLayer _itemIndex))))
    (define/public (jm_attemptBuild_5 _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _layerInterface _itemIndex)
    (let ([_cost JR.null][_capital JR.null][_stringBuffer JR.null][_advancedRTSPlayerLayerInterface JR.null][_advancedPlayerOwnedRTSLayers JR.null])
      (let/ec jreturn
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
            (JR.send _rtsPlayerLayerInterface jm_add_1 (BuildingSound.jm_getInstance_0))
            (JR.send _capital jm_removeMoney_1 _cost)
            (JR.send (AssignWaypointsUtil.jm_getInstance_0) jm_set_2 _layerInterface _associatedRtsLayer)
            (JR.send _layerManager jm_appendAt_2 _layerInterface (PlayersSingletonFactory.jstatic_total))
            (set! _advancedRTSPlayerLayerInterface _rtsPlayerLayerInterface)
            (set! _advancedPlayerOwnedRTSLayers (JR.send _advancedRTSPlayerLayerInterface jm_getAdvancedPlayerOwnedRTSLayers_0))
            (JR.send _advancedPlayerOwnedRTSLayers jm_addUnit_1 _layerInterface)
            (when (not (JR.send _rtsPlayerLayerInterface jm_implmentsArtificialIntelligenceCompositeInterface_0))
                (begin
                (JR.send (GameNotificationEventHandler.jm_getInstance_0) jm_fireEvent_1 (JR.get-field f_newUnitGameNotificationEvent this)))))
            (begin
            (JR.send _rtsPlayerLayerInterface jm_add_1 (ErrorSound.jm_getInstance_0))
            (when (not (JR.send _rtsPlayerLayerInterface jm_implmentsArtificialIntelligenceCompositeInterface_0))
                (begin
                (JR.send (GameNotificationEventHandler.jm_getInstance_0) jm_fireEvent_1 (JR.get-field f_noMoneyGameNotificationEvent this)))))))))))
(define (UnitRTSFormInput.jclassValue) UnitRTSFormInput%)
(JR.registerType "UnitRTSFormInput" UnitRTSFormInput%)

(JR.registerClass! UnitRTSFormInput% RTSFormInput% #f)

(define UnitRTSFormInput.jcell_DECAL_ID 'jnone)
(define (UnitRTSFormInput.jstatic_DECAL_ID)
  (JR.clinitChain RTSFormInput%)
  (when (eq? UnitRTSFormInput.jcell_DECAL_ID 'jnone) (set! UnitRTSFormInput.jcell_DECAL_ID (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 23)))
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
        (JR.set-field! f_noMoneyGameNotificationEvent this (GameNotificationEvent.jnew_5 this (JR.get-field f_NO_MONEY (RTSGameStrings.jm_getInstance_0)) (JR.send _smallIntegerSingletonFactory jm_getAt_1 2) (JR.get-field f_WHITE _basicColorFactory) (JR.get-field f_FALSE (BooleanFactory.jm_getInstance_0))))
        (JR.set-field! f_newUnitGameNotificationEvent this (GameNotificationEvent.jnew_5 this (JR.get-field f_NEW_UNIT (RTSGameStrings.jm_getInstance_0)) (JR.send _smallIntegerSingletonFactory jm_getAt_1 2) (JR.get-field f_WHITE _basicColorFactory) (JR.get-field f_FALSE (BooleanFactory.jm_getInstance_0))))
        (JR.send (JR.send this jm_getHashtable_0) jm_put_2 (WorkWaypoint.jstatic_ID) (JR.send _smallIntegerSingletonFactory jm_getAt_1 50)))))
(define (UnitRTSFormInput.jnew_1 _groupInterface)
  (JR.clinitChain RTSFormInput%)
  (define this (new UnitRTSFormInput% [jclass "UnitRTSFormInput"]))
  (UnitRTSFormInput.jinit_1 this _groupInterface)
  this)



