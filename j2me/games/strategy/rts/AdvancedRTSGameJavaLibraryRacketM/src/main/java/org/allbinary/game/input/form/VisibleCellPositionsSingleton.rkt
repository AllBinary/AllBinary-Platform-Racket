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
  "../../../../../org/allbinary/game/layer/building/event/BuildingEventListenerInterface.rkt"
  "../../../../../org/allbinary/layer/event/ScrollMapEventListenerInterface.rkt")
(lazy-require ["../../../../../javax/microedition/lcdui/game/SimpleTiledLayer.rkt" (SimpleTiledLayer.jnew_4)])
(lazy-require ["../../../../../org/allbinary/game/layer/building/event/LocalPlayerBuildingEventHandler.rkt" (LocalPlayerBuildingEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/ForcedLogUtil.rkt" (ForcedLogUtil.jm_log_2)])
(lazy-require ["../../../../../org/allbinary/layer/event/ScrollMapEventHandler.rkt" (ScrollMapEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/util/event/EventStrings.rkt" (EventStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/layer/building/event/BuildingEventListenerInterface.rkt"))
(provide (all-from-out "../../../../../org/allbinary/layer/event/ScrollMapEventListenerInterface.rkt"))

(define VisibleCellPositionsSingleton%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.form.VisibleCellPositionsSingleton")
    (field [f_stationaryVisibleCellPositions JR.null])
    (field [f_visibleCellPositions JR.null])
    (field [f_currentlyVisibleCellPositions JR.null])
    (field [f_ALL_VISIBLE_TILEDLAYER JR.null])
    (field [f_simpleTiledLayer JR.null])
    (field [f_paintSimpleTiledLayer JR.null])
    (field [f_currentIndex 0])
    (define/public (jm_init_1 _simpleTiledLayer)
    (let ([_rows JR.null][_columns JR.null])
      (let/ec jreturn
        (JR.set-field! f_paintSimpleTiledLayer this (JR.get-field f_ALL_VISIBLE_TILEDLAYER this))
        (JR.set-field! f_currentIndex this 0)
        (set! _rows (JR.send _simpleTiledLayer jm_getRows_0))
        (set! _columns (JR.send _simpleTiledLayer jm_getColumns_0))
        (JR.set-field! f_stationaryVisibleCellPositions this (JR.newTypedArray #\S 0 _rows _columns))
        (JR.set-field! f_visibleCellPositions this (JR.newTypedArray #\S 0 _rows _columns))
        (JR.set-field! f_currentlyVisibleCellPositions this (JR.newTypedArray #\S 0 _rows _columns))
        (JR.send this jm_setSimpleTiledLayer_1 _simpleTiledLayer))))
    (define/public (jm_onEvent_1 _eventObject)
    (let ()
      (let/ec jreturn
        (ForcedLogUtil.jm_log_2 (JR.get-field f_PERFORMANCE_MESSAGE (EventStrings.jm_getInstance_0)) this))))
    (define/public (jm_onBuildingEvent_1 _event)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_paintSimpleTiledLayer this (JR.get-field f_simpleTiledLayer this)))))
    (define/public (jm_onMoveEvent_1 _scrollMapEvent)
    (let ()
      (let/ec jreturn
        (JR.send this jm_move_2 (JR.send _scrollMapEvent jm_getDx_0) (JR.send _scrollMapEvent jm_getDy_0)))))
    (define/public (jm_addStationaryCellPositions_1 _list)
    (let ([_cellPosition JR.null][_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.i32 (- (JR.send _list jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _cellPosition (JR.send _list jm_get_1 _index))
            (JR.update! (vector-ref (vector-ref (JR.get-field f_stationaryVisibleCellPositions this) (JR.send _cellPosition jm_getRow_0)) (JR.send _cellPosition jm_getColumn_0)) jold (JR.i32 (+ jold 1))))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))
    (define/public (jm_removeStationaryCellPositions_1 _list)
    (let ([_cellPosition JR.null][_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.i32 (- (JR.send _list jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _cellPosition (JR.send _list jm_get_1 _index))
            (JR.update! (vector-ref (vector-ref (JR.get-field f_stationaryVisibleCellPositions this) (JR.send _cellPosition jm_getRow_0)) (JR.send _cellPosition jm_getColumn_0)) jold (JR.i32 (- jold 1))))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))
    (define/public (jm_update_0)
    (let ([_temp JR.null][_index2 JR.null][_index JR.null])
      (let/ec jreturn
        (when (= (JR.get-field f_currentIndex this) 0)
            (begin
            (set! _temp (JR.get-field f_currentlyVisibleCellPositions this))
            (JR.set-field! f_currentlyVisibleCellPositions this (JR.get-field f_visibleCellPositions this))
            (JR.set-field! f_visibleCellPositions this _temp)
            (begin
                (set! _index (JR.i32 (- (JR.length (JR.get-field f_visibleCellPositions this)) 1)))
                (let/ec jbreak (let jloop () (when (>= _index 0)
                    (let/ec jcontinue
                (begin
                    (set! _index2 (JR.i32 (- (JR.length (vector-ref (JR.get-field f_visibleCellPositions this) 0)) 1)))
                    (let/ec jbreak (let jloop () (when (>= _index2 0)
                        (let/ec jcontinue
                    (vector-set! (vector-ref (JR.get-field f_visibleCellPositions this) _index) _index2 (vector-ref (vector-ref (JR.get-field f_stationaryVisibleCellPositions this) _index) _index2)))
                        (set! _index2 (JR.i32 (- _index2 1))) (jloop))))))
                    (set! _index (JR.i32 (- _index 1))) (jloop)))))))
        (JR.update! (JR.get-field f_currentIndex this) jold (JR.i32 (+ jold 1)))
        (when (> (JR.get-field f_currentIndex this) 10)
            (begin
            (JR.set-field! f_currentIndex this 0))))))
    (define/public (jm_shouldProcess_0)
    (let ()
      (let/ec jreturn
        (if (= (JR.get-field f_currentIndex this) 0)
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_addCellPositions_1 _list)
    (let ([_cellPosition JR.null][_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.i32 (- (JR.send _list jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _cellPosition (JR.send _list jm_get_1 _index))
            (JR.update! (vector-ref (vector-ref (JR.get-field f_visibleCellPositions this) (JR.send _cellPosition jm_getRow_0)) (JR.send _cellPosition jm_getColumn_0)) jold (JR.i32 (+ jold 1))))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))
    (define/public (jm_isVisible_1 _cellPosition)
    (let ()
      (let/ec jreturn
        (if (> (vector-ref (vector-ref (JR.get-field f_visibleCellPositions this) (JR.send _cellPosition jm_getRow_0)) (JR.send _cellPosition jm_getColumn_0)) 0)
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_move_2 _dx _dy)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_getSimpleTiledLayer_0) jm_moveDXY_2 _dx _dy))))
    (define/public (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_paintSimpleTiledLayer this) jm_paint_2 _graphics (JR.get-field f_currentlyVisibleCellPositions this)))))
    (define/public (jm_setSimpleTiledLayer_1 _simpleTiledLayer)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_simpleTiledLayer this _simpleTiledLayer))))
    (define/public (jm_getSimpleTiledLayer_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_simpleTiledLayer this)))))))
(define (VisibleCellPositionsSingleton.jclassValue) VisibleCellPositionsSingleton%)
(JR.registerType "VisibleCellPositionsSingleton" VisibleCellPositionsSingleton%)

(define VisibleCellPositionsSingleton.jcell_instance 'jnone)
(define (VisibleCellPositionsSingleton.jstatic_instance)
  (when (eq? VisibleCellPositionsSingleton.jcell_instance 'jnone) (set! VisibleCellPositionsSingleton.jcell_instance (VisibleCellPositionsSingleton.jnew_0)))
  VisibleCellPositionsSingleton.jcell_instance)
(define (VisibleCellPositionsSingleton.jsetstatic_instance value) (set! VisibleCellPositionsSingleton.jcell_instance value))

(define (VisibleCellPositionsSingleton.jinit_0 this)
    (set-field! f_stationaryVisibleCellPositions this (JR.get-field f_NULL_SHORT_ARRAY_ARRAY (NullUtil.jm_getInstance_0)))
    (set-field! f_visibleCellPositions this (JR.get-field f_NULL_SHORT_ARRAY_ARRAY (NullUtil.jm_getInstance_0)))
    (set-field! f_currentlyVisibleCellPositions this (JR.get-field f_NULL_SHORT_ARRAY_ARRAY (NullUtil.jm_getInstance_0)))
    (set-field! f_ALL_VISIBLE_TILEDLAYER this (SimpleTiledLayer.jnew_4 0 0 0 0))
    (set-field! f_simpleTiledLayer this (JR.get-field f_ALL_VISIBLE_TILEDLAYER this))
    (set-field! f_paintSimpleTiledLayer this (JR.get-field f_ALL_VISIBLE_TILEDLAYER this))
    
    (let ()
      (let/ec jreturn
        (JR.send (LocalPlayerBuildingEventHandler.jm_getInstance_0) jm_addListenerInterface_1 this)
        (JR.send (ScrollMapEventHandler.jm_getInstance_0) jm_addListenerInterface_1 this))))
(define (VisibleCellPositionsSingleton.jnew_0)
  (define this (new VisibleCellPositionsSingleton% [jclass "VisibleCellPositionsSingleton"]))
  (VisibleCellPositionsSingleton.jinit_0 this)
  this)

(define (VisibleCellPositionsSingleton.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (VisibleCellPositionsSingleton.jstatic_instance)))))



