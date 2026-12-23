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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/Animation.rkt")
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/CanvasStrings.rkt" (CanvasStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.rkt" (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)])
(lazy-require ["./AllBinaryGameLayerManager.rkt" (AllBinaryGameLayerManager.jm_getNullInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/Animation.rkt"))

(define PathAnimation%
  (class Animation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.PathAnimation")
    (field [f_logUtil JR.null])
    (field [f_linePathAnimation JR.null])
    (field [f_pathFindingLayer JR.null])
    (field [f_allBinaryGameLayerManagerP JR.null])
    (field [f_startColor JR.null])
    (field [f_middleColor JR.null])
    (field [f_endColor JR.null])
    (define/public (jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_allBinaryGameLayerManagerP this _allBinaryGameLayerManager))))
    (define/override (jm_nextFrame_0)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ([_waypointBehaviorBase JR.null][_geographicMapCellHistory JR.null][_list JR.null][_size JR.null][_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null][_tiledLayer JR.null][_geographicMapCellPosition JR.null][_nextPoint JR.null][_point JR.null][_start JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Cleared Target" this (JR.get-field f_PAINT (CanvasStrings.jm_getInstance_0)))))])
            (set! _waypointBehaviorBase (JR.send (JR.get-field f_pathFindingLayer this) jm_getWaypointBehavior_0))
            (when (not (JR.null? _waypointBehaviorBase))
                (begin
                (set! _geographicMapCellHistory (JR.send _waypointBehaviorBase jm_getCurrentGeographicMapCellHistory_0))
                (set! _list (JR.send _geographicMapCellHistory jm_getTracked_0))
                (set! _size (JR.send _list jm_size_0))
                (when (> _size 0)
                    (begin
                    (set! _geographicMapCompositeInterface (JR.get-field f_allBinaryGameLayerManagerP this))
                    (set! _geographicMapInterface (vector-ref (JR.send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
                    (set! _tiledLayer (JR.send _geographicMapInterface jm_getAllBinaryTiledLayer_0))
                    (set! _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
                    (set! _nextPoint JR.null)
                    (set! _point JR.null)
                    (set! _start (JR.i32 (- _size 2)))
                    (begin
                        (set! _index 0)
                        (let/ec jbreak (let jloop () (when (< _index (JR.i32 (- _size 1)))
                            (let/ec jcontinue
                        (if (= _index _start)
                            (begin
                            (JR.send this jm_setBasicColorP_1 (JR.get-field f_startColor this))
                            (JR.send (JR.get-field f_basicSetColorUtil this) jm_setBasicColorP3_3 _graphics (JR.send this jm_getBasicColorP_0) (JR.send this jm_getColor_0)))
                            (if (JR.send _geographicMapCellHistory jm_isVisited_1 _geographicMapCellPosition)
                            (begin
                            (JR.send this jm_setBasicColorP_1 (JR.get-field f_endColor this))
                            (JR.send (JR.get-field f_basicSetColorUtil this) jm_setBasicColorP3_3 _graphics (JR.send this jm_getBasicColorP_0) (JR.send this jm_getColor_0)))
                            (begin
                            (JR.send this jm_setBasicColorP_1 (JR.get-field f_middleColor this))
                            (JR.send (JR.get-field f_basicSetColorUtil this) jm_setBasicColorP3_3 _graphics (JR.send this jm_getBasicColorP_0) (JR.send this jm_getColor_0)))))
                        (set! _geographicMapCellPosition (JR.send _list jm_get_1 _index))
                        (set! _point (JR.send _geographicMapCellPosition jm_getMidPoint_0))
                        (set! _geographicMapCellPosition (JR.send _list jm_get_1 (JR.i32 (+ _index 1))))
                        (set! _nextPoint (JR.send _geographicMapCellPosition jm_getMidPoint_0))
                        (JR.send (JR.get-field f_linePathAnimation this) jm_paint_4 _graphics _point _nextPoint _tiledLayer))
                            (set! _index (JR.i32 (+ _index 1))) (jloop)))))))))))))))
(define (PathAnimation.jclassValue) PathAnimation%)
(JR.registerType "PathAnimation" PathAnimation%)

(JR.registerClass! PathAnimation% Animation% #f)

(define (PathAnimation.jinit_2 this _pathFindingLayer _linePathAnimation)
  (Animation.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (set-field! f_allBinaryGameLayerManagerP this (AllBinaryGameLayerManager.jm_getNullInstance_0))
    (set-field! f_startColor this (JR.get-field f_RED (BasicColorFactory.jm_getInstance_0)))
    (set-field! f_middleColor this (JR.get-field f_BLUE (BasicColorFactory.jm_getInstance_0)))
    (set-field! f_endColor this (JR.get-field f_GREEN (BasicColorFactory.jm_getInstance_0)))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_pathFindingLayer this _pathFindingLayer)
        (JR.set-field! f_linePathAnimation this _linePathAnimation))))
(define (PathAnimation.jnew_2 _pathFindingLayer _linePathAnimation)
  (JR.clinitChain Animation%)
  (define this (new PathAnimation% [jclass "PathAnimation"]))
  (PathAnimation.jinit_2 this _pathFindingLayer _linePathAnimation)
  this)



