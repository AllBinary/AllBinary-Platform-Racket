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
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener.rkt"
  "./RTSPlayerGameInput.rkt")
(lazy-require ["../../../../org/allbinary/game/layer/MultiSelectPaintable.rkt" (MultiSelectPaintable.jnew_0)])
(lazy-require ["../../../../org/allbinary/game/layer/RTSGameStrings.rkt" (RTSGameStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/state/GameStateFactory.rkt" (GameStateFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/motion/button/EndLevelNoBuildingSelectedTouchButtonsBuilder.rkt" (EndLevelNoBuildingSelectedTouchButtonsBuilder.jnew_0)])
(lazy-require ["../../../../org/allbinary/input/motion/button/EndLevelTouchButtonsBuilder.rkt" (EndLevelTouchButtonsBuilder.jnew_0)])
(lazy-require ["../../../../org/allbinary/input/motion/button/NoBuildingSelectedTouchButtonsBuilder.rkt" (NoBuildingSelectedTouchButtonsBuilder.jnew_0)])
(lazy-require ["../../../../org/allbinary/input/motion/button/RTSTouchButtonsBuilder.rkt" (RTSTouchButtonsBuilder.jnew_0)])
(lazy-require ["../../../../org/allbinary/media/audio/SelectBuildingSound.rkt" (SelectBuildingSound.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/java/bool/BooleanFactory.rkt" (BooleanFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/hud/event/GameNotificationEvent.rkt" (GameNotificationEvent.jnew_5)])
(lazy-require ["../../../../org/allbinary/game/layer/hud/event/GameNotificationEventHandler.rkt" (GameNotificationEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.rkt" (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/form/ScrollSelectionForm.rkt" (ScrollSelectionForm.jm_getNullScrollSelectionForm_0)])
(lazy-require ["../../../../org/allbinary/graphics/form/item/ABCustomItem.rkt" (ABCustomItem.jm_getNullInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/paint/NullInitUpdatePaintable.rkt" (NullInitUpdatePaintable.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory.rkt" (TouchMotionGestureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler.rkt" (BasicMotionGesturesHandler.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/math/RectangleCollisionUtil.rkt" (RectangleCollisionUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/audio/ErrorSound.rkt" (ErrorSound.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./RTSPlayerGameInput.rkt"))
(provide (all-from-out "../../../../org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener.rkt"))

(define HumanRTSPlayerGameInput%
  (class RTSPlayerGameInput%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.HumanRTSPlayerGameInput")
    (field [f_isDragging #f])
    (field [f_gameStateFactory JR.null])
    (field [f_rectangleCollisionUtil JR.null])
    (field [f_touchMotionGestureFactory JR.null])
    (field [f_PRESSED JR.null])
    (field [f_RELEASED JR.null])
    (field [f_touchButtonsBuilderFactory JR.null])
    (field [f_notYoursGameNotificationEvent JR.null])
    (field [f_selectedRtsLayer JR.null])
    (field [f_startPoint JR.null])
    (field [f_endPoint JR.null])
    (field [f_POSSIBLE JR.null])
    (field [f_AT JR.null])
    (field [f_METHOD JR.null])
    (field [f_ADDING JR.null])
    (field [f_SPACE JR.null])
    (field [f_multiSelectPaintable JR.null])
    (define/override (jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
    (let ([_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null])
      (let/ec jreturn
        (set! _geographicMapCompositeInterface _allBinaryGameLayerManager)
        (set! _geographicMapInterface (vector-ref (JR.send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
        (JR.send (JR.get-field f_notYoursGameNotificationEvent this) jm_setBasicColorP_1 (JR.send _geographicMapInterface jm_getForegroundBasicColor_0)))))
    (define/public (jm_processDraggingMotionInput_1 _layerManager)
    (let ([_motionGestureEvent JR.null][_motionGestureInput JR.null][_rtsFormInput JR.null][_point JR.null][_previousRtsFormInput JR.null])
      (let/ec jreturn
        (set! _motionGestureEvent (JR.send (JR.send this jm_getMotionGestureInputList_0) jm_get_1 (JR.i32 (- (JR.send (JR.send this jm_getMotionGestureInputList_0) jm_size_0) 1))))
        (set! _motionGestureInput (JR.send _motionGestureEvent jm_getMotionGesture_0))
        (set! _rtsFormInput (JR.send this jm_getSelectedRtsFormInput_0))
        (if (eq? _motionGestureInput (JR.get-field f_PRESSED this))
            (begin
            (set! _point (JR.send _motionGestureEvent jm_getCurrentPoint_0))
            (when (JR.send (JR.send (JR.send this jm_getRtsPlayerLayerInterface_0) jm_getCurrentScrollSelectionForm_0) jm_isInForm_1 _point)
                (begin
                (JR.set-field! f_isDragging this (JR.send _rtsFormInput jm_processSticky_4 (JR.send this jm_getSelectedRtsLayer_0) (JR.send this jm_getRtsPlayerLayerInterface_0) _layerManager _point)))))
            (when (eq? _motionGestureInput (JR.get-field f_RELEASED this))
            (begin
            (set! _point (JR.send _motionGestureEvent jm_getCurrentPoint_0))
            (if (JR.send (JR.send (JR.send this jm_getRtsPlayerLayerInterface_0) jm_getCurrentScrollSelectionForm_0) jm_isInForm_1 _point)
                (begin
                (JR.send _rtsFormInput jm_processAtPoint_4 (JR.send this jm_getSelectedRtsLayer_0) (JR.send this jm_getRtsPlayerLayerInterface_0) _layerManager _point))
                (if (JR.send _rtsFormInput jm_isStickyItemSelected_0)
                (begin
                (set! _previousRtsFormInput _rtsFormInput)
                (JR.send this jm_select_1 _motionGestureEvent)
                (JR.send (JR.send this jm_getSelectedBuildingPlayerGameInput_0) jm_selectAllPreselected_0)
                (JR.send _previousRtsFormInput jm_processAtPoint_4 (JR.send this jm_getSelectedRtsLayer_0) (JR.send this jm_getRtsPlayerLayerInterface_0) _layerManager _point)
                (JR.send (JR.send this jm_getSelectedBuildingPlayerGameInput_0) jm_deselectAllPreselected_0))
                (begin
                (JR.send this jm_select_1 _motionGestureEvent))))
            (JR.send _rtsFormInput jm_setStickyItemSelected_1 #f)
            (JR.send _rtsFormInput jm_setSelectedStickyItem_1 (ABCustomItem.jm_getNullInstance_0))
            (JR.send _rtsFormInput jm_setSelectedStickyItemIndex_1 (JR.i32 (- 1)))
            (jreturn #t))))
        (jreturn #f))))
    (define/public (jm_makeSelection_0)
    (let ([_rtsLayerList JR.null][_rectX1 JR.null][_rectY1 JR.null][_rectX2 JR.null][_rectY2 JR.null][_stringBuffer JR.null][_rtsLayer JR.null][_viewPosition JR.null][_index JR.null][_gameLayer JR.null][_lastRTSLayer JR.null])
      (let/ec jreturn
        (set! _rtsLayerList (JR.get-field f_rtsLayerList (JR.send (JR.send this jm_getRtsPlayerLayerInterface_0) jm_getPlayerOwnedRTSLayers_0)))
        (set! _rectX1 (JR.send (JR.get-field f_startPoint this) jm_getX_0))
        (set! _rectY1 (JR.send (JR.get-field f_startPoint this) jm_getY_0))
        (set! _rectX2 (JR.send (JR.get-field f_endPoint this) jm_getX_0))
        (set! _rectY2 (JR.send (JR.get-field f_endPoint this) jm_getY_0))
        (when (> _rectX1 _rectX2)
            (begin
            (set! _rectX2 _rectX1)
            (set! _rectX1 (JR.send (JR.get-field f_endPoint this) jm_getX_0))))
        (when (> _rectY1 _rectY2)
            (begin
            (set! _rectY2 _rectY1)
            (set! _rectY1 (JR.send (JR.get-field f_endPoint this) jm_getY_0))))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_AT this))
        (JR.send _stringBuffer jm_appendint_1 _rectX1)
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE this))
        (JR.send _stringBuffer jm_appendint_1 _rectY1)
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE this))
        (JR.send _stringBuffer jm_appendint_1 _rectX2)
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE this))
        (JR.send _stringBuffer jm_appendint_1 _rectY2)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_METHOD this))
        (set! _rtsLayer JR.null)
        (begin
            (set! _index (JR.i32 (- (JR.send _rtsLayerList jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _rtsLayer (JR.send _rtsLayerList jm_get_1 _index))
            (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
            (set! _viewPosition (JR.send _rtsLayer jm_getViewPosition_0))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_POSSIBLE this))
            (JR.send _stringBuffer jm_append_1 (JR.send _rtsLayer jm_getName_0))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE this))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_AT this))
            (JR.send _stringBuffer jm_appendint_1 (JR.i32 (+ (JR.send _viewPosition jm_getX_0) (JR.send _rtsLayer jm_getHalfWidth_0))))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE this))
            (JR.send _stringBuffer jm_appendint_1 (JR.i32 (+ (JR.send _viewPosition jm_getY_0) (JR.send _rtsLayer jm_getHalfHeight_0))))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_METHOD this))
            (when (JR.send (JR.get-field f_rectangleCollisionUtil this) jm_isInside_6 _rectX1 _rectY1 _rectX2 _rectY2 (JR.i32 (+ (JR.send _viewPosition jm_getX_0) (JR.send _rtsLayer jm_getHalfWidth_0))) (JR.i32 (+ (JR.send _viewPosition jm_getY_0) (JR.send _rtsLayer jm_getHalfHeight_0))))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_ADDING this)) jm_append_1 (JR.send _rtsLayer jm_getName_0)) jm_toString_0) this (JR.get-field f_METHOD this))
                (JR.send _rtsLayer jm_select_0)
                (JR.send (JR.send this jm_getSelectedBuildingPlayerGameInput_0) jm_addSelectedRTSLayer_1 _rtsLayer))))
                (set! _index (JR.i32 (- _index 1))) (jloop)))))
        (set! _gameLayer (JR.send (JR.send this jm_getSelectedBuildingPlayerGameInput_0) jm_getLastSelectedRtsLayer_0))
        (when (not (eq? _gameLayer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (begin
            (set! _lastRTSLayer _gameLayer)
            (when (not (eq? (JR.send _lastRTSLayer jm_getScrollSelectionForm_0) (ScrollSelectionForm.jm_getNullScrollSelectionForm_0)))
                (begin
                (JR.send this jm_updateForm_2 (JR.send _lastRTSLayer jm_getScrollSelectionForm_0) (JR.send _lastRTSLayer jm_getRTSFormInput_0))
                (JR.send this jm_setSelectedRtsLayer_1 _lastRTSLayer)))))
        (JR.send this jm_updatePaintable_0))))
    (define/public (jm_processSelectionBoxMotionInput_1 _layerManager)
    (let ([_motionGestureEvent JR.null][_motionGestureInput JR.null][_point JR.null][_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.i32 (- (JR.send (JR.send this jm_getMotionGestureInputList_0) jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _motionGestureEvent (JR.send (JR.send this jm_getMotionGestureInputList_0) jm_get_1 _index))
            (set! _motionGestureInput (JR.send _motionGestureEvent jm_getMotionGesture_0))
            (set! _point (JR.send _motionGestureEvent jm_getCurrentPoint_0))
            (if (eq? _motionGestureInput (JR.get-field f_PRESSED (JR.get-field f_touchMotionGestureFactory this)))
                (begin
                (JR.set-field! f_startPoint this _point)
                (JR.set-field! f_endPoint this _point))
                (if (eq? _motionGestureInput (JR.get-field f_RELEASED (JR.get-field f_touchMotionGestureFactory this)))
                (begin
                (JR.set-field! f_endPoint this _point)
                (JR.send this jm_makeSelection_0)
                (JR.set-field! f_startPoint this (JR.get-field f_ZERO_ZERO (PointFactory.jm_getInstance_0)))
                (JR.set-field! f_endPoint this (JR.get-field f_ZERO_ZERO (PointFactory.jm_getInstance_0))))
                (begin
                (JR.set-field! f_endPoint this _point)))))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))
    (define/override (jm_processMotionInput_1 _layerManager)
    (let ([_endDrag JR.null])
      (let/ec jreturn
        (when (> (JR.send (JR.send this jm_getMotionGestureInputList_0) jm_size_0) 0)
            (begin
            (set! _endDrag (JR.send this jm_processDraggingMotionInput_1 _layerManager))
            (when (not (JR.get-field f_isDragging this))
                (begin
                (JR.send this jm_processSelectionBoxMotionInput_1 _layerManager)))
            (when _endDrag
                (begin
                (JR.set-field! f_isDragging this #f)))))
        (JR.send (JR.send this jm_getMotionGestureInputList_0) jm_clear_0))))
    (define/override (jm_setSelectedRtsFormInput_1 _selectedRtsFormInput)
    (let ([_logUtil JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_START (CommonLabels.jm_getInstance_0))) jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 _selectedRtsFormInput)) jm_toString_0) this "setSelectedRtsFormInput")
        (super jm_setSelectedRtsFormInput_1 _selectedRtsFormInput)
        (JR.send this jm_setSelectedRtsLayer_1 (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))))
    (define/public (jm_updateFormForLayer_1 _rtsLayer)
    (let ([_scrollSelectionForm JR.null])
      (let/ec jreturn
        (set! _scrollSelectionForm (JR.send _rtsLayer jm_getScrollSelectionForm_0))
        (if (and (not (eq? _scrollSelectionForm (ScrollSelectionForm.jm_getNullScrollSelectionForm_0))) (eq? (vector-ref (JR.send (JR.send this jm_getRtsPlayerLayerInterface_0) jm_getGroupInterface_0) 0) (vector-ref (JR.send _rtsLayer jm_getGroupInterface_0) 0)))
            (begin
            (JR.send this jm_updateForm_2 _scrollSelectionForm (JR.send _rtsLayer jm_getRTSFormInput_0))
            (JR.send (JR.send this jm_getSelectedBuildingPlayerGameInput_0) jm_setSelectedRTSLayer_1 (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
            (JR.send this jm_setSelectedRtsLayer_1 _rtsLayer))
            (begin
            (JR.send (JR.send this jm_getRtsPlayerLayerInterface_0) jm_setCurrentScrollSelectionForm_1 (JR.send (JR.send this jm_getRtsPlayerLayerInterface_0) jm_getBuildingScrollSelectionForm_0))
            (JR.send this jm_setSelectedRtsFormInput_1 (JR.send (JR.send this jm_getRtsPlayerLayerInterface_0) jm_getRTSFormInput_0))
            (JR.send (JR.send this jm_getSelectedBuildingPlayerGameInput_0) jm_setSelectedRTSLayer_1 (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))))))
    (define/public (jm_updateForm_2 _scrollSelectionForm _rtfFormInput)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_getRtsPlayerLayerInterface_0) jm_setCurrentScrollSelectionForm_1 _scrollSelectionForm)
        (JR.send this jm_setSelectedRtsFormInput_1 _rtfFormInput))))
    (define/override (jm_setSelectedRTSLayer_2 _rtSLayer _geographicMapCellPosition)
    (let ([_gameCanvas JR.null][_endLevelNoBuildingSelectedTouchButtonsBuilder JR.null][_rtsLayer JR.null][_endLevelTouchButtonsBuilder JR.null])
      (let/ec jreturn
        (when (and (not (eq? _rtSLayer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))) (not (eq? (vector-ref (JR.send (JR.send this jm_getRtsPlayerLayerInterface_0) jm_getGroupInterface_0) 0) (vector-ref (JR.send _rtSLayer jm_getGroupInterface_0) 0))))
            (begin
            (JR.send (JR.send this jm_getRtsPlayerLayerInterface_0) jm_add_1 (ErrorSound.jm_getInstance_0))
            (JR.send (GameNotificationEventHandler.jm_getInstance_0) jm_fireEvent_1 (JR.get-field f_notYoursGameNotificationEvent this))
            (jreturn (void))))
        (set! _gameCanvas (JR.send this jm_getGameCanvas_0))
        (if (not (eq? _rtSLayer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (begin
            (JR.send (JR.send this jm_getRtsPlayerLayerInterface_0) jm_add_1 (SelectBuildingSound.jm_getInstance_0))
            (set! _rtsLayer _rtSLayer)
            (JR.send _rtsLayer jm_select_0)
            (JR.send this jm_updateFormForLayer_1 _rtsLayer)
            (if (eq? (JR.send _gameCanvas jm_getGameState_0) (JR.get-field f_PLAYING_GAME_STATE (JR.get-field f_gameStateFactory this)))
                (begin
                (if (JR.send _rtsLayer jm_isSelfUpgradeable_0)
                    (begin
                    (JR.send _gameCanvas jm_updateCurrentTouchInputFactory_1 (RTSTouchButtonsBuilder.jnew_0)))
                    (begin
                    (JR.send _gameCanvas jm_updateCurrentTouchInputFactory_1 (NoBuildingSelectedTouchButtonsBuilder.jnew_0)))))
                (begin
                (set! _endLevelTouchButtonsBuilder (EndLevelTouchButtonsBuilder.jnew_0))
                (when (not (JR.null? (JR.get-field f_touchButtonsBuilderFactory this)))
                    (begin
                    (JR.send _endLevelTouchButtonsBuilder jm_add_1 (JR.send (JR.get-field f_touchButtonsBuilderFactory this) jm_getInstance_0))))
                (JR.send _gameCanvas jm_updateCurrentTouchInputFactory_1 _endLevelTouchButtonsBuilder))))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Set Player Default Form" this "setSelectedRTSLayer")
            (JR.send (JR.send this jm_getRtsPlayerLayerInterface_0) jm_setCurrentScrollSelectionForm_1 (JR.send (JR.send this jm_getRtsPlayerLayerInterface_0) jm_getBuildingScrollSelectionForm_0))
            (JR.send this jm_setSelectedRtsFormInput_1 (JR.send (JR.send this jm_getRtsPlayerLayerInterface_0) jm_getRTSFormInput_0))
            (JR.send (JR.send this jm_getSelectedBuildingPlayerGameInput_0) jm_setSelectedRTSLayer_1 (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
            (if (eq? (JR.send _gameCanvas jm_getGameState_0) (JR.get-field f_PLAYING_GAME_STATE (JR.get-field f_gameStateFactory this)))
                (begin
                (JR.send _gameCanvas jm_updateCurrentTouchInputFactory_1 (NoBuildingSelectedTouchButtonsBuilder.jnew_0)))
                (begin
                (set! _endLevelNoBuildingSelectedTouchButtonsBuilder (EndLevelNoBuildingSelectedTouchButtonsBuilder.jnew_0))
                (when (not (JR.null? (JR.get-field f_touchButtonsBuilderFactory this)))
                    (begin
                    (JR.send _endLevelNoBuildingSelectedTouchButtonsBuilder jm_add_1 (JR.send (JR.get-field f_touchButtonsBuilderFactory this) jm_getInstance_0))))
                (JR.send _gameCanvas jm_updateCurrentTouchInputFactory_1 _endLevelNoBuildingSelectedTouchButtonsBuilder)))))
        (JR.send (JR.send this jm_getSelectedRtsFormInput_0) jm_setSelectedGeographicCellPosition_1 _geographicMapCellPosition)
        (JR.send (JR.send this jm_getSelectedBuildingPlayerGameInput_0) jm_setSelectedRTSLayer_1 _rtSLayer)
        (JR.send this jm_updatePaintable_0))))
    (define/override (jm_updatePaintable_0)
    (let ([_list JR.null][_rtsLayer JR.null][_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null])
      (let/ec jreturn
        (set! _list (JR.send (JR.send this jm_getSelectedBuildingPlayerGameInput_0) jm_getSelectedBasicArrayList_0))
        (if (> (JR.send _list jm_size_0) 1)
            (begin
            (set! _geographicMapCompositeInterface (JR.send this jm_getGameCanvas_0))
            (set! _geographicMapInterface (vector-ref (JR.send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
            (JR.send (JR.get-field f_multiSelectPaintable this) jm_setBasicColorP_1 (JR.send _geographicMapInterface jm_getForegroundBasicColor_0))
            (JR.send (JR.get-field f_multiSelectPaintable this) jm_update_1 _list)
            (JR.send (JR.send this jm_getRTSLayerInfoPaintable_0) jm_updateRTSLayerInfoSelection_1 (JR.get-field f_multiSelectPaintable this)))
            (if (= (JR.send _list jm_size_0) 1)
            (begin
            (set! _rtsLayer (JR.send _list jm_get_1 0))
            (JR.send (JR.send this jm_getRTSLayerInfoPaintable_0) jm_updateRTSLayerInfoSelection_1 (JR.send _rtsLayer jm_createHudPaintable_0)))
            (begin
            (JR.send (JR.send this jm_getRTSLayerInfoPaintable_0) jm_updateRTSLayerInfoInit_1 (NullInitUpdatePaintable.jm_getInstance_0))))))))
    (define/override (jm_paint_1 _graphics)
    (let ([_rectX1 JR.null][_rectY1 JR.null][_rectX2 JR.null][_rectY2 JR.null])
      (let/ec jreturn
        (super jm_paint_1 _graphics)
        (when (and (not (eq? (JR.get-field f_startPoint this) (JR.get-field f_ZERO_ZERO (PointFactory.jm_getInstance_0)))) (not (eq? (JR.get-field f_endPoint this) (JR.get-field f_ZERO_ZERO (PointFactory.jm_getInstance_0)))))
            (begin
            (JR.send _graphics jm_setColor_1 (JR.valueCall (JR.get-field f_RED (BasicColorFactory.jm_getInstance_0)) 'jm_intValue_0))
            (set! _rectX1 (JR.send (JR.get-field f_startPoint this) jm_getX_0))
            (set! _rectY1 (JR.send (JR.get-field f_startPoint this) jm_getY_0))
            (set! _rectX2 (JR.send (JR.get-field f_endPoint this) jm_getX_0))
            (set! _rectY2 (JR.send (JR.get-field f_endPoint this) jm_getY_0))
            (when (> _rectX1 _rectX2)
                (begin
                (set! _rectX2 _rectX1)
                (set! _rectX1 (JR.send (JR.get-field f_endPoint this) jm_getX_0))))
            (when (> _rectY1 _rectY2)
                (begin
                (set! _rectY2 _rectY1)
                (set! _rectY1 (JR.send (JR.get-field f_endPoint this) jm_getY_0))))
            (JR.send _graphics jm_drawRect_4 _rectX1 _rectY1 (JR.i32 (- _rectX2 _rectX1)) (JR.i32 (- _rectY2 _rectY1))))))))
    (define/public (jm_onMotionGestureEvent_1 _motionGestureEvent)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_getMotionGestureInputList_0) jm_add_1 _motionGestureEvent))))
    (define/public (jm_onScrolledMotionGestureEvent_1 _motionGestureEvent)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getSelectedRtsLayer_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_selectedRtsLayer this)))))
    (define/public (jm_setSelectedRtsLayer_1 _selectedRtsLayer)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_selectedRtsLayer this _selectedRtsLayer))))))
(define (HumanRTSPlayerGameInput.jclassValue) HumanRTSPlayerGameInput%)
(JR.registerType "HumanRTSPlayerGameInput" HumanRTSPlayerGameInput%)

(JR.registerClass! HumanRTSPlayerGameInput% RTSPlayerGameInput% #f)

(define (HumanRTSPlayerGameInput.jinit_8 this _gameCanvas _inputList _playerInputId _towerInfoPaintable _rtsPlayerLayerInterface _layerPositionFinderInterface _selectRTSLayerVisitorFactoryInterface _touchButtonsBuilderFactory)
  (RTSPlayerGameInput.jinit_7 this _gameCanvas _inputList _playerInputId _towerInfoPaintable _rtsPlayerLayerInterface _layerPositionFinderInterface _selectRTSLayerVisitorFactoryInterface)
    (set-field! f_isDragging this #f)
    (set-field! f_gameStateFactory this (GameStateFactory.jm_getInstance_0))
    (set-field! f_rectangleCollisionUtil this (RectangleCollisionUtil.jm_getInstance_0))
    (set-field! f_touchMotionGestureFactory this (TouchMotionGestureFactory.jm_getInstance_0))
    (set-field! f_PRESSED this (JR.get-field f_PRESSED (JR.get-field f_touchMotionGestureFactory this)))
    (set-field! f_RELEASED this (JR.get-field f_RELEASED (JR.get-field f_touchMotionGestureFactory this)))
    
    
    (set-field! f_selectedRtsLayer this (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
    (set-field! f_startPoint this (JR.get-field f_ZERO_ZERO (PointFactory.jm_getInstance_0)))
    (set-field! f_endPoint this (JR.get-field f_ZERO_ZERO (PointFactory.jm_getInstance_0)))
    (set-field! f_POSSIBLE this "Possible: ")
    (set-field! f_AT this "At: ")
    (set-field! f_METHOD this "makeSelection")
    (set-field! f_ADDING this "Adding: ")
    (set-field! f_SPACE this (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0)))
    (set-field! f_multiSelectPaintable this (MultiSelectPaintable.jnew_0))
    (let ([_basicColorFactory JR.null])
      (let/ec jreturn
        (void)
        (JR.set-field! f_touchButtonsBuilderFactory this _touchButtonsBuilderFactory)
        (set! _basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (JR.set-field! f_notYoursGameNotificationEvent this (GameNotificationEvent.jnew_5 this (JR.get-field f_NOT_YOURS (RTSGameStrings.jm_getInstance_0)) (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 2) (JR.get-field f_PINK _basicColorFactory) (JR.get-field f_FALSE (BooleanFactory.jm_getInstance_0))))
        (JR.send (BasicMotionGesturesHandler.jm_getInstance_0) jm_addListenerInterface_1 this))))
(define (HumanRTSPlayerGameInput.jnew_8 _gameCanvas _inputList _playerInputId _towerInfoPaintable _rtsPlayerLayerInterface _layerPositionFinderInterface _selectRTSLayerVisitorFactoryInterface _touchButtonsBuilderFactory)
  (JR.clinitChain RTSPlayerGameInput%)
  (define this (new HumanRTSPlayerGameInput% [jclass "HumanRTSPlayerGameInput"]))
  (HumanRTSPlayerGameInput.jinit_8 this _gameCanvas _inputList _playerInputId _towerInfoPaintable _rtsPlayerLayerInterface _layerPositionFinderInterface _selectRTSLayerVisitorFactoryInterface _touchButtonsBuilderFactory)
  this)



