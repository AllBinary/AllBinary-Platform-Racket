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
;; package org.allbinary.game.layer.geographic.map

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/layer/AllBinaryLayer.rkt"
  "../../../../../../org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEventListenerInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/ForcedLogUtil.rkt" (ForcedLogUtil.jm_log_2)])
(lazy-require ["../../../../../../org/allbinary/animation/vector/CircleFilledAnimation.rkt" (CircleFilledAnimation.jnew_3)])
(lazy-require ["../../../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/Rectangle.rkt" (Rectangle.jnew_3)])
(lazy-require ["../../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/util/event/EventStrings.rkt" (EventStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEventHandler.rkt" (GeographicMapCellPositionEventHandler.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/layer/AllBinaryLayer.rkt"))
(provide (all-from-out "../../../../../../org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEventListenerInterface.rkt"))

(define MiniMapLayer%
  (class AllBinaryLayer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.geographic.map.MiniMapLayer")
    (field [f_allBinaryTiledLayer JR.null])
    (field [f_geographicMapCellPositionFactory JR.null])
    (field [f_list JR.null])
    (field [f_basicColorList JR.null])
    (field [f_positionList JR.null])
    (field [f_animationInterface JR.null])
    (define/public (jm_init_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_allBinaryTiledLayer this) jm_setPosition_3 (JR.get-field f_x this) (JR.get-field f_y this) (JR.get-field f_z this)))))
    (define/public (jm_onEvent_1 _eventObject)
    (let ()
      (let/ec jreturn
        (ForcedLogUtil.jm_log_2 (JR.get-field f_PERFORMANCE_MESSAGE (EventStrings.jm_getInstance_0)) this))))
    (define/public (jm_onRemoveGeographicMapCellPositionEvent_1 _geographicMapCellPositionEvent)
    (let ([_colorCompositeInterface JR.null][_index JR.null])
      (let/ec jreturn
        (set! _colorCompositeInterface (JR.send _geographicMapCellPositionEvent jm_getSource_0))
        (set! _index (JR.send (JR.get-field f_list this) jm_indexOf_1 _colorCompositeInterface))
        (when (>= _index 0)
            (begin
            (JR.send (JR.get-field f_list this) jm_removeAt_1 _index)
            (JR.send (JR.get-field f_basicColorList this) jm_removeAt_1 _index)
            (JR.send (JR.get-field f_positionList this) jm_removeAt_1 _index))))))
    (define/public (jm_onGeographicMapCellPositionEvent_1 _geographicMapCellPositionEvent)
    (let ([_colorCompositeInterface JR.null][_layerIndex JR.null][_size JR.null][_nextColorCompositeInterface JR.null][_index JR.null][_geographicMapCellPosition JR.null][_point JR.null][_basicColor JR.null])
      (let/ec jreturn
        (set! _colorCompositeInterface (JR.send _geographicMapCellPositionEvent jm_getSource_0))
        (set! _layerIndex (JR.i32 (- 1)))
        (set! _size (JR.send (JR.get-field f_list this) jm_size_0))
        (set! _nextColorCompositeInterface JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _nextColorCompositeInterface (JR.send (JR.get-field f_list this) jm_get_1 _index))
            (when (eq? _nextColorCompositeInterface _colorCompositeInterface)
                (begin
                (set! _layerIndex _index)
                (jbreak (void)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _geographicMapCellPosition (JR.send (JR.get-field f_geographicMapCellPositionFactory this) jm_getInstance_1 (JR.send _geographicMapCellPositionEvent jm_getGeographicMapCellPosition_0)))
        (set! _point (JR.send _geographicMapCellPosition jm_getPoint_0))
        (if (= _layerIndex (JR.i32 (- 1)))
            (begin
            (JR.send (JR.get-field f_list this) jm_add_1 _colorCompositeInterface)
            (set! _basicColor (JR.send _colorCompositeInterface jm_getBasicColorP_0))
            (JR.send (JR.get-field f_basicColorList this) jm_add_1 _basicColor)
            (JR.send (JR.get-field f_positionList this) jm_add_1 _point)
            (set! _layerIndex (JR.i32 (- (JR.send (JR.get-field f_basicColorList this) jm_size_0) 1))))
            (begin
            (JR.send (JR.get-field f_positionList this) jm_set_2 _layerIndex _point))))))
    (define/public (jm_paintDots_1 _graphics)
    (let ([_localPositionList JR.null][_localBasicColorList JR.null][_length JR.null][_point JR.null][_basicColor JR.null][_index JR.null])
      (let/ec jreturn
        (set! _localPositionList (JR.get-field f_positionList this))
        (set! _localBasicColorList (JR.get-field f_basicColorList this))
        (set! _length (JR.send _localPositionList jm_size_0))
        (set! _point JR.null)
        (set! _basicColor JR.null)
        (begin
            (set! _index _length)
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (set! _point (JR.send _localPositionList jm_get_1 _index))
            (set! _basicColor (JR.send _localBasicColorList jm_get_1 _index))
            (JR.send _graphics jm_setColor_1 (JR.valueCall _basicColor 'jm_intValue_0))
            (JR.send (JR.get-field f_animationInterface this) jm_setBasicColorP_1 _basicColor)
            (JR.send (JR.get-field f_animationInterface this) jm_paintXY_3 _graphics (JR.i32 (+ (JR.send _point jm_getX_0) (JR.get-field f_x this))) (JR.i32 (+ (JR.send _point jm_getY_0) (JR.get-field f_y this))))) (jloop))))))))
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_allBinaryTiledLayer this) jm_paint_1 _graphics)
        (JR.send this jm_paintDots_1 _graphics))))))
(define (MiniMapLayer.jclassValue) MiniMapLayer%)
(JR.registerType "MiniMapLayer" MiniMapLayer%)

(JR.registerClass! MiniMapLayer% AllBinaryLayer% #f)

(define (MiniMapLayer.jinit_2 this _geographicMapInterface _viewPosition)
  (AllBinaryLayer.jinit_3 this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (Rectangle.jnew_3 (JR.send (PointFactory.jm_getInstance_0) jm_createXY_2 0 (JR.send _viewPosition jm_getY_0)) (JR.send (JR.send _geographicMapInterface jm_getAllBinaryTiledLayer_0) jm_getWidth_0) (JR.send (JR.send _geographicMapInterface jm_getAllBinaryTiledLayer_0) jm_getHeight_0)) _viewPosition)
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_allBinaryTiledLayer this (JR.send _geographicMapInterface jm_getAllBinaryTiledLayer_0))
        (JR.set-field! f_geographicMapCellPositionFactory this (JR.send _geographicMapInterface jm_getGeographicMapCellPositionFactory_0))
        (JR.set-field! f_animationInterface this (CircleFilledAnimation.jnew_3 (JR.send (JR.get-field f_allBinaryTiledLayer this) jm_getCellWidth_0) (JR.send (JR.get-field f_allBinaryTiledLayer this) jm_getCellHeight_0) (JR.get-field f_WHITE (BasicColorFactory.jm_getInstance_0))))
        (JR.set-field! f_list this (BasicArrayListD.jnew_0))
        (JR.set-field! f_basicColorList this (BasicArrayListD.jnew_0))
        (JR.set-field! f_positionList this (BasicArrayListD.jnew_0))
        (JR.send (GeographicMapCellPositionEventHandler.jm_getInstance_0) jm_addListener_1 this)
        (JR.send this jm_init_0))))
(define (MiniMapLayer.jnew_2 _geographicMapInterface _viewPosition)
  (JR.clinitChain AllBinaryLayer%)
  (define this (new MiniMapLayer% [jclass "MiniMapLayer"]))
  (MiniMapLayer.jinit_2 this _geographicMapInterface _viewPosition)
  this)



