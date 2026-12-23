#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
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
(lazy-require ["../../../../javax/microedition/lcdui/Canvas.rkt" (Canvas.jstatic_UP Canvas.jstatic_DOWN Canvas.jstatic_KEY_NUM9 Canvas.jstatic_KEY_NUM7)])
(lazy-require ["../../../../javax/microedition/lcdui/Graphics.rkt" (Graphics.jstatic_TOP Graphics.jstatic_BOTTOM Graphics.jstatic_VCENTER)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/InputFeatureFactory.rkt" (InputFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/input/event/GameKeyEvent.rkt" (GameKeyEvent.jstatic_NONE)])
(lazy-require ["../../../../org/allbinary/game/layer/AllBinaryGameLayerManager.rkt" (AllBinaryGameLayerManager.jm_getNullInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton.rkt" (DisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/layer/event/ScrollMapEvent.rkt" (ScrollMapEvent.jnew_1)])
(lazy-require ["../../../../org/allbinary/layer/event/ScrollMapEventHandler.rkt" (ScrollMapEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./InputFactory.rkt" (InputFactory.jm_getInstance_0)])
(lazy-require ["./ScrollMapUpGameInputProcessor.rkt" (ScrollMapUpGameInputProcessor.jnew_1)])
(lazy-require ["./ScrollMapDownGameInputProcessor.rkt" (ScrollMapDownGameInputProcessor.jnew_1)])
(lazy-require ["./ScrollMapRightGameInputProcessor.rkt" (ScrollMapRightGameInputProcessor.jnew_1)])
(lazy-require ["./ScrollMapLeftGameInputProcessor.rkt" (ScrollMapLeftGameInputProcessor.jnew_1)])
(lazy-require ["./GameInputProcessorUtil.rkt" (GameInputProcessorUtil.jm_init_1)])
(provide (all-defined-out))
(provide (all-from-out "./PlayerGameInput.rkt"))

(define ScrollMapPlayerGameInput%
  (class PlayerGameInput%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.ScrollMapPlayerGameInput")
    (field [f_inputProcessorArray JR.null])
    (field [f_border 0])
    (field [f_inputList JR.null])
    (field [f_isSingleKeyProcessing #f])
    (field [f_geographicMapInterface JR.null])
    (field [f_maxBottom 0])
    (field [f_maxRight 0])
    (field [f_scrollMapEvent JR.null])
    (define/public (jm_move_2 _dx _dy)
    (let ([_terrainTiledLayer JR.null])
      (let/ec jreturn
        (set! _terrainTiledLayer (JR.send (JR.get-field f_geographicMapInterface this) jm_getAllBinaryTiledLayer_0))
        (JR.send _terrainTiledLayer jm_moveDXY_2 (JR.i32 (- _dx)) (JR.i32 (- _dy)))
        (JR.send (JR.get-field f_scrollMapEvent this) jm_setDxDy_2 (JR.i32 (- _dx)) (JR.i32 (- _dy)))
        (JR.send (ScrollMapEventHandler.jm_getInstance_0) jm_fireEvent_1 (JR.get-field f_scrollMapEvent this)))))
    (define/public (jm_init_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_maxBottom this (JR.send this jm_getSpecialHeight_0))
        (JR.set-field! f_maxRight this (JR.send this jm_getSpecialWidth_0)))))
    (define/public (jm_scrollMiddleX_0)
    (let ([_terrainTiledLayer JR.null][_displayInfo JR.null][_diffX JR.null])
      (let/ec jreturn
        (set! _terrainTiledLayer (JR.send (JR.get-field f_geographicMapInterface this) jm_getAllBinaryTiledLayer_0))
        (set! _displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (JR.send this jm_move_2 (JR.i32 (- (JR.send _terrainTiledLayer jm_getXP_0))) 0)
        (if (< (JR.send _terrainTiledLayer jm_getWidth_0) (JR.send _displayInfo jm_getLastWidth_0))
            (begin
            (set! _diffX (arithmetic-shift (JR.i32 (- (JR.send _displayInfo jm_getLastWidth_0) (JR.send _terrainTiledLayer jm_getWidth_0))) (- (bitwise-and 1 31))))
            (JR.send this jm_move_2 (JR.i32 (- _diffX)) 0))
            (begin
            (set! _diffX (arithmetic-shift (JR.i32 (- (JR.send _terrainTiledLayer jm_getWidth_0) (JR.send _displayInfo jm_getLastWidth_0))) (- (bitwise-and 1 31))))
            (JR.send this jm_move_2 _diffX 0))))))
    (define/public (jm_scrollY_1 _anchor)
    (let ([_terrainTiledLayer JR.null][_displayInfo JR.null][_diffY JR.null])
      (let/ec jreturn
        (set! _terrainTiledLayer (JR.send (JR.get-field f_geographicMapInterface this) jm_getAllBinaryTiledLayer_0))
        (set! _displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (if (= _anchor (Graphics.jstatic_TOP))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Top" this "scrollY"))
            (if (= _anchor (Graphics.jstatic_BOTTOM))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Bottom" this "scrollY")
            (set! _diffY (JR.i32 (- (JR.send _terrainTiledLayer jm_getHeight_0) (JR.send _displayInfo jm_getLastHeight_0))))
            (JR.send this jm_move_2 0 _diffY))
            (if (= _anchor (Graphics.jstatic_VCENTER))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Center" this "scrollY")
            (set! _diffY (JR.idiv (JR.i32 (- (JR.send _terrainTiledLayer jm_getHeight_0) (JR.send _displayInfo jm_getLastHeight_0))) 2))
            (JR.send this jm_move_2 0 _diffY))
            (begin
            (raise (JR.newException "Exception" "No Such Anchor Supported")))))))))
    (define/public (jm_up_0)
    (let ([_y JR.null])
      (let/ec jreturn
        (set! _y (JR.i32 (- (JR.send (JR.send (JR.get-field f_geographicMapInterface this) jm_getAllBinaryTiledLayer_0) jm_getYP_0) 10)))
        (when (JR.send this jm_keepOnMapMinY_1 _y)
            (begin
            (JR.send this jm_move_2 0 (JR.i32 (- 10))))))))
    (define/public (jm_down_0)
    (let ([_y JR.null])
      (let/ec jreturn
        (set! _y (JR.i32 (+ (JR.i32 (- (JR.send (JR.send (JR.get-field f_geographicMapInterface this) jm_getAllBinaryTiledLayer_0) jm_getYP_0))) 10)))
        (when (JR.send this jm_keepOnMapMaxY_1 _y)
            (begin
            (JR.send this jm_move_2 0 10))))))
    (define/public (jm_right_0)
    (let ([_x JR.null])
      (let/ec jreturn
        (set! _x (JR.i32 (+ (JR.send (JR.send (JR.get-field f_geographicMapInterface this) jm_getAllBinaryTiledLayer_0) jm_getYP_0) 10)))
        (when (JR.send this jm_keepOnMapMinX_1 _x)
            (begin
            (JR.send this jm_move_2 10 0))))))
    (define/public (jm_left_0)
    (let ([_x JR.null])
      (let/ec jreturn
        (set! _x (JR.i32 (- (JR.i32 (- (JR.send (JR.send (JR.get-field f_geographicMapInterface this) jm_getAllBinaryTiledLayer_0) jm_getYP_0))) 10)))
        (when (JR.send this jm_keepOnMapMaxX_1 _x)
            (begin
            (JR.send this jm_move_2 (JR.i32 (- 10)) 0))))))
    (define/public (jm_initInputProcessors_0)
    (let ()
      (let/ec jreturn
        (vector-set! (JR.get-field f_inputProcessorArray this) (Canvas.jstatic_UP) (ScrollMapUpGameInputProcessor.jnew_1 this))
        (vector-set! (JR.get-field f_inputProcessorArray this) (Canvas.jstatic_DOWN) (ScrollMapDownGameInputProcessor.jnew_1 this))
        (vector-set! (JR.get-field f_inputProcessorArray this) (Canvas.jstatic_KEY_NUM9) (ScrollMapRightGameInputProcessor.jnew_1 this))
        (vector-set! (JR.get-field f_inputProcessorArray this) (Canvas.jstatic_KEY_NUM7) (ScrollMapLeftGameInputProcessor.jnew_1 this))
        (GameInputProcessorUtil.jm_init_1 (JR.get-field f_inputProcessorArray this)))))
    (define/public (jm_processInputKey_1 _key)
    (let ()
      (let/ec jreturn
        (JR.send (vector-ref (JR.get-field f_inputProcessorArray this) _key) jm_processEvent_2 (AllBinaryGameLayerManager.jm_getNullInstance_0) (GameKeyEvent.jstatic_NONE)))))
    (define/public (jm_processInput_1 _layerManager)
    (let ([_size JR.null][_key JR.null][_gameKeyEvent JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS_INPUT (JR.get-field f_gameInputStrings this)) _e)))])
            (set! _size (JR.send (JR.get-field f_inputList this) jm_size_0))
            (set! _key 0)
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _gameKeyEvent (JR.send (JR.get-field f_inputList this) jm_get_1 _index))
                (set! _key (JR.send _gameKeyEvent jm_getKey_0))
                (JR.send this jm_processInputKey_1 _key))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (if (JR.get-field f_isSingleKeyProcessing this)
                (begin
                (JR.send this jm_clear_0))
                (begin
                (JR.send this jm_update_0)))))))
    (define/public (jm_getSpecialHeight_0)
    (let ([_terrainTiledLayer JR.null][_displayInfo JR.null])
      (let/ec jreturn
        (set! _terrainTiledLayer (JR.send (JR.get-field f_geographicMapInterface this) jm_getAllBinaryTiledLayer_0))
        (set! _displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (if (> (JR.send _terrainTiledLayer jm_getHeight_0) (JR.send _displayInfo jm_getLastHeight_0))
            (begin
            (jreturn (JR.i32 (- (JR.send _terrainTiledLayer jm_getHeight_0) (JR.send _displayInfo jm_getLastHeight_0)))))
            (begin
            (jreturn (JR.i32 (+ (JR.i32 (- (JR.send _displayInfo jm_getLastHeight_0) (JR.send _terrainTiledLayer jm_getHeight_0))) (JR.send _terrainTiledLayer jm_getCellHeight_0)))))))))
    (define/public (jm_getSpecialWidth_0)
    (let ([_terrainTiledLayer JR.null][_displayInfo JR.null])
      (let/ec jreturn
        (set! _terrainTiledLayer (JR.send (JR.get-field f_geographicMapInterface this) jm_getAllBinaryTiledLayer_0))
        (set! _displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (if (> (JR.send _terrainTiledLayer jm_getWidth_0) (JR.send _displayInfo jm_getLastWidth_0))
            (begin
            (jreturn (JR.i32 (- (JR.send _terrainTiledLayer jm_getWidth_0) (JR.send _displayInfo jm_getLastWidth_0)))))
            (begin
            (jreturn (JR.i32 (+ (JR.i32 (- (JR.send _displayInfo jm_getLastWidth_0) (JR.send _terrainTiledLayer jm_getWidth_0))) (JR.send _terrainTiledLayer jm_getCellWidth_0)))))))))
    (define/public (jm_keepOnMapMaxY_1 _newY)
    (let ([_y JR.null])
      (let/ec jreturn
        (set! _y (JR.send (JR.send (JR.get-field f_geographicMapInterface this) jm_getAllBinaryTiledLayer_0) jm_getYP_0))
        (if (> _y (JR.i32 (+ (JR.get-field f_maxBottom this) (JR.get-field f_border this))))
            (begin
            (jreturn #f))
            (begin
            (jreturn #t))))))
    (define/public (jm_keepOnMapMinY_1 _newY)
    (let ([_y JR.null])
      (let/ec jreturn
        (set! _y (JR.send (JR.send (JR.get-field f_geographicMapInterface this) jm_getAllBinaryTiledLayer_0) jm_getYP_0))
        (if (< _y (JR.i32 (- (JR.get-field f_border this))))
            (begin
            (jreturn #f))
            (begin
            (jreturn #t))))))
    (define/public (jm_keepOnMapMaxX_1 _newX)
    (let ([_x JR.null])
      (let/ec jreturn
        (set! _x (JR.send (JR.send (JR.get-field f_geographicMapInterface this) jm_getAllBinaryTiledLayer_0) jm_getXP_0))
        (if (< _x (JR.i32 (- (JR.i32 (- (JR.get-field f_maxRight this))) (JR.get-field f_border this))))
            (begin
            (jreturn #f))
            (begin
            (jreturn #t))))))
    (define/public (jm_keepOnMapMinX_1 _newX)
    (let ([_x JR.null])
      (let/ec jreturn
        (set! _x (JR.send (JR.send (JR.get-field f_geographicMapInterface this) jm_getAllBinaryTiledLayer_0) jm_getXP_0))
        (if (> _x (JR.get-field f_border this))
            (begin
            (jreturn #f))
            (begin
            (jreturn #t))))))))
(define (ScrollMapPlayerGameInput.jclassValue) ScrollMapPlayerGameInput%)
(JR.registerType "ScrollMapPlayerGameInput" ScrollMapPlayerGameInput%)

(JR.registerClass! ScrollMapPlayerGameInput% PlayerGameInput% #f)

(define (ScrollMapPlayerGameInput.jinit_3 this _geographicMapInterface _list _playerInputId)
  (PlayerGameInput.jinit_3 this _list (BasicArrayListD.jnew_0) _playerInputId)
    (set-field! f_inputProcessorArray this (JR.newArray JR.null (JR.get-field f_MAX (InputFactory.jm_getInstance_0))))
    (set-field! f_border this 150)
    
    (set-field! f_isSingleKeyProcessing this (or (JR.send (Features.jm_getInstance_0) jm_isFeature_1 (JR.get-field f_SINGLE_KEY_REPEAT_PRESS (InputFeatureFactory.jm_getInstance_0))) (JR.send (Features.jm_getInstance_0) jm_isFeature_1 (JR.get-field f_SINGLE_KEY_PRESS (InputFeatureFactory.jm_getInstance_0)))))
    
    
    
    (set-field! f_scrollMapEvent this (ScrollMapEvent.jnew_1 this))
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_initInputProcessors_0)
        (JR.set-field! f_geographicMapInterface this _geographicMapInterface)
        (JR.set-field! f_inputList this _list)
        (JR.send this jm_init_0))))
(define (ScrollMapPlayerGameInput.jnew_3 _geographicMapInterface _list _playerInputId)
  (JR.clinitChain PlayerGameInput%)
  (define this (new ScrollMapPlayerGameInput% [jclass "ScrollMapPlayerGameInput"]))
  (ScrollMapPlayerGameInput.jinit_3 this _geographicMapInterface _list _playerInputId)
  this)



