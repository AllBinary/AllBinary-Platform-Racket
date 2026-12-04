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
  "./PlayerGameInput.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/Canvas.rkt" (Canvas.jstatic_KEY_NUM3 Canvas.jstatic_LEFT Canvas.jstatic_RIGHT Canvas.jstatic_KEY_NUM0 Canvas.jstatic_KEY_POUND Canvas.jstatic_KEY_NUM1)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/InputFeatureFactory.rkt" (InputFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/input/form/NullRTSFormInputFactory.rkt" (NullRTSFormInputFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/NullRTSLayer.rkt" (NullRTSLayer.jstatic_NULL_RTS_LAYER)])
(lazy-require ["../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.rkt" (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/layer/AllBinaryLayer.rkt" (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/audio/SecondaryPlayerQueueFactory.rkt" (SecondaryPlayerQueueFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/audio/SelectSound.rkt" (SelectSound.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.rkt" (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)])
(lazy-require ["../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["./InputFactory.rkt" (InputFactory.jm_getInstance_0)])
(lazy-require ["./ScrollMapPlayerGameInput.rkt" (ScrollMapPlayerGameInput.jnew_3)])
(lazy-require ["./SelectedRTSLayersPlayerGameInput.rkt" (SelectedRTSLayersPlayerGameInput.jnew_5)])
(lazy-require ["./RTSPlayerLeftGameInputProcessor.rkt" (RTSPlayerLeftGameInputProcessor.jnew_1)])
(lazy-require ["./RTSPlayerRightGameInputProcessor.rkt" (RTSPlayerRightGameInputProcessor.jnew_1)])
(lazy-require ["./RTSPlayerFireGameInputProcessor.rkt" (RTSPlayerFireGameInputProcessor.jnew_1)])
(lazy-require ["./GameInputProcessorUtil.rkt" (GameInputProcessorUtil.jm_init_1)])
(provide (all-defined-out))
(provide (all-from-out "./PlayerGameInput.rkt"))

(define RTSPlayerGameInput%
  (class PlayerGameInput%
    (super-new)
    (field [f_inputProcessorArray JR.null])
    (field [f_removeInputProcessorArray JR.null])
    (field [f_inputList JR.null])
    (field [f_isSingleKeyProcessing #f])
    (field [f_gameCanvas JR.null])
    (field [f_motionGestureInputList JR.null])
    (field [f_scrollPlayerGameInput JR.null])
    (field [f_selectedRTSLayerPlayerGameInput JR.null])
    (field [f_towerInfoPaintable JR.null])
    (field [f_rtsPlayerLayerInterface JR.null])
    (field [f_layerPositionFinderInterface JR.null])
    (field [f_selectedRtsFormInput JR.null])
    (define/public (jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
    (let ()
      (let/ec jreturn
        (send (get-field f_selectedRTSLayerPlayerGameInput this) jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
        (when (not (eq? (get-field f_selectedRtsFormInput this) (NullRTSFormInputFactory.jm_getInstance_0)))
            (begin
            (send (get-field f_selectedRtsFormInput this) jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager))))))
    (define/public (jm_onDisplayChangeEvent_1 _displayChangeEvent)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) #t) (lambda (_e)
            (JR.className (get-field f_logUtil this)))])
            (JR.className (get-field f_logUtil this))
            (send (send this jm_getRTSLayerInfoPaintable_0) jm_update_0)))))
    (define/public (jm_left_0)
    (let ()
      (let/ec jreturn
        (JR.className (send (get-field f_rtsPlayerLayerInterface this) jm_getCurrentScrollSelectionForm_0)))))
    (define/public (jm_right_0)
    (let ()
      (let/ec jreturn
        (JR.className (send (get-field f_rtsPlayerLayerInterface this) jm_getCurrentScrollSelectionForm_0)))))
    (define/public (jm_initInputProcessors_0)
    (let ()
      (let/ec jreturn
        (vector-set! (get-field f_inputProcessorArray this) (Canvas.jstatic_LEFT) (RTSPlayerLeftGameInputProcessor.jnew_1 this))
        (vector-set! (get-field f_inputProcessorArray this) (Canvas.jstatic_KEY_NUM0) (vector-ref (get-field f_inputProcessorArray this) (Canvas.jstatic_LEFT)))
        (vector-set! (get-field f_inputProcessorArray this) (Canvas.jstatic_RIGHT) (RTSPlayerRightGameInputProcessor.jnew_1 this))
        (vector-set! (get-field f_inputProcessorArray this) (Canvas.jstatic_KEY_POUND) (vector-ref (get-field f_inputProcessorArray this) (Canvas.jstatic_RIGHT)))
        (vector-set! (get-field f_removeInputProcessorArray this) (Canvas.jstatic_KEY_NUM1) (RTSPlayerFireGameInputProcessor.jnew_1 this))
        (vector-set! (get-field f_removeInputProcessorArray this) (Canvas.jstatic_KEY_NUM3) (vector-ref (get-field f_removeInputProcessorArray this) (Canvas.jstatic_KEY_NUM1)))
        (vector-set! (get-field f_removeInputProcessorArray this) (Canvas.jstatic_KEY_NUM3) (vector-ref (get-field f_removeInputProcessorArray this) (Canvas.jstatic_KEY_NUM1)))
        (vector-set! (get-field f_removeInputProcessorArray this) (Canvas.jstatic_LEFT) (vector-ref (get-field f_removeInputProcessorArray this) (Canvas.jstatic_KEY_NUM1)))
        (vector-set! (get-field f_removeInputProcessorArray this) (Canvas.jstatic_RIGHT) (vector-ref (get-field f_removeInputProcessorArray this) (Canvas.jstatic_KEY_NUM1)))
        (vector-set! (get-field f_removeInputProcessorArray this) (Canvas.jstatic_KEY_NUM0) (vector-ref (get-field f_removeInputProcessorArray this) (Canvas.jstatic_KEY_NUM1)))
        (vector-set! (get-field f_removeInputProcessorArray this) (Canvas.jstatic_KEY_POUND) (vector-ref (get-field f_removeInputProcessorArray this) (Canvas.jstatic_KEY_NUM1)))
        (GameInputProcessorUtil.jm_init_1 (get-field f_inputProcessorArray this))
        (GameInputProcessorUtil.jm_init_1 (get-field f_removeInputProcessorArray this)))))
    (define/public (jm_processInput_1 _layerManager)
    (let ([_size JR.null][_key JR.null][_gameKeyEvent JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) #t) (lambda (_e)
            (JR.className (get-field f_logUtil this)))])
            (send this jm_processMotionInput_1 _layerManager)
            (set! _size (send (get-field f_inputList this) jm_size_0))
            (set! _key 0)
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _gameKeyEvent (send (get-field f_inputList this) jm_get_1 _index))
                (set! _key (send _gameKeyEvent jm_getKey_0))
                (send (send this jm_getScrollPlayerGameInput_0) jm_processInputKey_1 _key)
                (send (send this jm_getSelectedBuildingPlayerGameInput_0) jm_processInputKey_1 _key)
                (JR.className (vector-ref (get-field f_inputProcessorArray this) _key))
                (JR.className (vector-ref (get-field f_removeInputProcessorArray this) _key)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (if (send this jm_isIsSingleKeyProcessing_0)
                (begin
                (send this jm_clear_0))
                (begin
                (send this jm_update_0)))))))
    (define/public (jm_processMotionInput_1 _layerManager)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_select_1 _motionGestureEvent)
    (let ([_point JR.null][_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null][_allBinaryTiledLayer JR.null][_x JR.null][_y JR.null][_geographicMapCellPosition JR.null][_commonLabels JR.null][_layer JR.null][_foundRTSLayer JR.null])
      (let/ec jreturn
        (set! _point (send _motionGestureEvent jm_getCurrentPoint_0))
        (set! _geographicMapCompositeInterface (send (get-field f_gameCanvas this) jm_getLayerManager_0))
        (set! _geographicMapInterface (vector-ref (send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
        (set! _allBinaryTiledLayer (send _geographicMapInterface jm_getAllBinaryTiledLayer_0))
        (set! _x (JR.i32 (+ (send _point jm_getX_0) (send _allBinaryTiledLayer jm_getXP_0))))
        (set! _y (JR.i32 (+ (send _point jm_getY_0) (send _allBinaryTiledLayer jm_getYP_0))))
        (set! _geographicMapCellPosition (send _geographicMapInterface jm_getCellPositionAtXYNoThrow_2 _x _y))
        (if (not (eq? _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (begin
            (send (SecondaryPlayerQueueFactory.jm_getInstance_0) jm_add_1 (SelectSound.jm_getInstance_0))
            (set! _layer (send (get-field f_layerPositionFinderInterface this) jm_getLayerInterface_1 _geographicMapCellPosition))
            (if (eq? _layer (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER))
                (begin
                (set! _layer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
                (begin
                (set! _geographicMapCellPosition (send _geographicMapInterface jm_getCellPositionAtXY_2 (send _layer jm_getXP_0) (send _layer jm_getYP_0)))))
            (set! _foundRTSLayer _layer)
            (send this jm_setSelectedRTSLayer_2 _foundRTSLayer _geographicMapCellPosition))
            (begin
            (set! _commonLabels (CommonLabels.jm_getInstance_0))
            (JR.className (get-field f_logUtil this)))))))
    (define/public (jm_setSelectedRTSLayer_2 _rtsLayer _geographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (send (send this jm_getSelectedBuildingPlayerGameInput_0) jm_setSelectedRTSLayer_1 _rtsLayer))))
    (define/public (jm_paint_1 _graphics)
    (let ([_geographicMapCellPosition JR.null][_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null][_allBinaryTiledLayer JR.null][_list JR.null][_width JR.null][_height JR.null][_point JR.null][_rtsLayer JR.null][_index JR.null])
      (let/ec jreturn
        (set! _geographicMapCellPosition (send (send this jm_getSelectedRtsFormInput_0) jm_getSelectedGeographicCellPosition_0))
        (set! _geographicMapCompositeInterface (send (get-field f_gameCanvas this) jm_getLayerManager_0))
        (set! _geographicMapInterface (vector-ref (send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
        (set! _allBinaryTiledLayer (send _geographicMapInterface jm_getAllBinaryTiledLayer_0))
        (send _graphics jm_setColor_1 (JR.className (get-field f_GREEN (BasicColorFactory.jm_getInstance_0))))
        (set! _list (send (send this jm_getSelectedBuildingPlayerGameInput_0) jm_getPaintSelectedRTSLayersList_0))
        (set! _width 0)
        (set! _height 0)
        (if (> (send _list jm_size_0) 0)
            (begin
            (begin
                (set! _index (JR.i32 (- (send _list jm_size_0) 1)))
                (let/ec jbreak (let jloop () (when (>= _index 0)
                    (let/ec jcontinue
                (set! _rtsLayer (send _list jm_get_1 _index))
                (set! _width (send _rtsLayer jm_getWidth_0))
                (set! _height (send _rtsLayer jm_getHeight_0))
                (send _graphics jm_drawRect_4 (JR.i32 (- (send _rtsLayer jm_getXP_0) (send _allBinaryTiledLayer jm_getXP_0))) (JR.i32 (- (send _rtsLayer jm_getYP_0) (send _allBinaryTiledLayer jm_getYP_0))) _width _height))
                    (set! _index (JR.i32 (- _index 1))) (jloop))))))
            (when (not (eq? _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (begin
            (set! _point (send _geographicMapCellPosition jm_getPoint_0))
            (set! _width (send _allBinaryTiledLayer jm_getCellWidth_0))
            (set! _height (send _allBinaryTiledLayer jm_getCellHeight_0))
            (send _graphics jm_drawRect_4 (JR.i32 (- (send _point jm_getX_0) (send _allBinaryTiledLayer jm_getXP_0))) (JR.i32 (- (send _point jm_getY_0) (send _allBinaryTiledLayer jm_getYP_0))) _width _height)))))))
    (define/public (jm_updatePaintable_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getSelectedBuildingPlayerGameInput_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_selectedRTSLayerPlayerGameInput this)))))
    (define/public (jm_getSelectedRtsFormInput_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_selectedRtsFormInput this)))))
    (define/public (jm_setSelectedRtsFormInput_1 _selectedRtsFormInput)
    (let ()
      (let/ec jreturn
        (JR.className (get-field f_logUtil this))
        (set-field! f_selectedRtsFormInput this _selectedRtsFormInput))))
    (define/public (jm_getRtsPlayerLayerInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_rtsPlayerLayerInterface this)))))
    (define/public (jm_getRTSLayerInfoPaintable_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_towerInfoPaintable this)))))
    (define/public (jm_getMotionGestureInputList_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_motionGestureInputList this)))))
    (define/public (jm_getGameCanvas_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_gameCanvas this)))))
    (define/public (jm_isIsSingleKeyProcessing_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_isSingleKeyProcessing this)))))
    (define/public (jm_getScrollPlayerGameInput_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_scrollPlayerGameInput this)))))))
(define (RTSPlayerGameInput.jclassValue) RTSPlayerGameInput%)

(JR.registerClass! RTSPlayerGameInput% PlayerGameInput% #f)

(define (RTSPlayerGameInput.jinit_7 this _gameCanvas _inputList _playerInputId _towerInfoPaintable _rtsPlayerLayerInterface _layerPositionFinderInterface _selectRTSLayerVisitorFactoryInterface)
  (PlayerGameInput.jinit_3 this _inputList (BasicArrayListD.jnew_0) _playerInputId)
    (set-field! f_inputProcessorArray this (JR.newArray JR.null (get-field f_MAX (InputFactory.jm_getInstance_0))))
    (set-field! f_removeInputProcessorArray this (JR.newArray JR.null (get-field f_MAX (InputFactory.jm_getInstance_0))))
    
    (set-field! f_isSingleKeyProcessing this (or (send (Features.jm_getInstance_0) jm_isFeature_1 (get-field f_SINGLE_KEY_REPEAT_PRESS (InputFeatureFactory.jm_getInstance_0))) (send (Features.jm_getInstance_0) jm_isFeature_1 (get-field f_SINGLE_KEY_PRESS (InputFeatureFactory.jm_getInstance_0)))))
    
    (set-field! f_motionGestureInputList this (BasicArrayListD.jnew_0))
    
    
    
    
    
    (set-field! f_selectedRtsFormInput this (NullRTSFormInputFactory.jm_getInstance_0))
    (let ([_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null])
      (let/ec jreturn
        (void)
        (send this jm_initInputProcessors_0)
        (set-field! f_gameCanvas this _gameCanvas)
        (set-field! f_inputList this _inputList)
        (set-field! f_towerInfoPaintable this _towerInfoPaintable)
        (set-field! f_rtsPlayerLayerInterface this _rtsPlayerLayerInterface)
        (set-field! f_selectedRTSLayerPlayerGameInput this (SelectedRTSLayersPlayerGameInput.jnew_5 (send this jm_getRTSLayerInfoPaintable_0) (send this jm_getRtsPlayerLayerInterface_0) (get-field f_inputList this) _playerInputId _selectRTSLayerVisitorFactoryInterface))
        (when (not (eq? (get-field f_rtsPlayerLayerInterface this) (NullRTSLayer.jstatic_NULL_RTS_LAYER)))
            (begin
            (send this jm_setSelectedRtsFormInput_1 (send (get-field f_rtsPlayerLayerInterface this) jm_getRTSFormInput_0))))
        (set! _geographicMapCompositeInterface (send (get-field f_gameCanvas this) jm_getLayerManager_0))
        (set! _geographicMapInterface (vector-ref (send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
        (set-field! f_scrollPlayerGameInput this (ScrollMapPlayerGameInput.jnew_3 _geographicMapInterface (get-field f_inputList this) _playerInputId))
        (set-field! f_layerPositionFinderInterface this _layerPositionFinderInterface))))
(define (RTSPlayerGameInput.jnew_7 _gameCanvas _inputList _playerInputId _towerInfoPaintable _rtsPlayerLayerInterface _layerPositionFinderInterface _selectRTSLayerVisitorFactoryInterface)
  (JR.clinitChain PlayerGameInput%)
  (define this (new RTSPlayerGameInput% [jclass "RTSPlayerGameInput"]))
  (RTSPlayerGameInput.jinit_7 this _gameCanvas _inputList _playerInputId _towerInfoPaintable _rtsPlayerLayerInterface _layerPositionFinderInterface _selectRTSLayerVisitorFactoryInterface)
  this)



