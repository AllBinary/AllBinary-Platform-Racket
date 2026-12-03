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
;; package org.allbinary.media.graphics.geography.map

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["./SimpleGeographicMapCellPositionFactory.rkt" (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)])
(lazy-require ["./GeographicMapCellType.rkt" (GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE)])
(provide (all-defined-out))

(define GeographicMapCellPositionTracking%
  (class JObject%
    (super-new)
    (field [f_currentGeographicMapCellPosition JR.null])
    (field [f_previousGeographicMapCellPosition JR.null])
    (field [f_newGeographicMapCellPosition JR.null])
    (field [f_currentCellType JR.null])
    (define/public (jm_getCurrentOverCellType_1 _geographicMap)
    (let ([_geographicMapCellPosition JR.null])
      (let/ec jreturn
        (set! _geographicMapCellPosition (get-field f_currentGeographicMapCellPosition this))
        (when (not (eq? _geographicMapCellPosition (get-field f_previousGeographicMapCellPosition this)))
            (begin
            (set-field! f_currentCellType this (send _geographicMap jm_getCellTypeAt_1 _geographicMapCellPosition))))
        (jreturn (get-field f_currentCellType this)))))
    (define/public (jm_updateStart_2 _gameCanvasInterface _layer)
    (let ([_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null])
      (let/ec jreturn
        (when (not (eq? _gameCanvasInterface (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (begin
            (set! _geographicMapCompositeInterface (send _gameCanvasInterface jm_getLayerManager_0))
            (set! _geographicMapInterface (vector-ref (send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
            (set-field! f_newGeographicMapCellPosition this (send _geographicMapInterface jm_getCellPositionAtXY_2 (JR.i32 (+ (send _layer jm_getXP_0) (send _layer jm_getHalfWidth_0))) (JR.i32 (+ (send _layer jm_getYP_0) (send _layer jm_getHalfHeight_0)))))
            (when (not (eq? (get-field f_newGeographicMapCellPosition this) (get-field f_currentGeographicMapCellPosition this)))
                (begin
                (set-field! f_currentGeographicMapCellPosition this (get-field f_newGeographicMapCellPosition this))
                (jreturn #t)))))
        (jreturn #f))))
    (define/public (jm_updateEnd_0)
    (let ()
      (let/ec jreturn
        (when (not (eq? (get-field f_currentGeographicMapCellPosition this) (get-field f_previousGeographicMapCellPosition this)))
            (begin
            (set-field! f_previousGeographicMapCellPosition this (get-field f_currentGeographicMapCellPosition this))
            (jreturn #t)))
        (jreturn #f))))
    (define/public (jm_getPreviousGeographicMapCellPosition_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_previousGeographicMapCellPosition this)))))
    (define/public (jm_getCurrentGeographicMapCellPosition_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_currentGeographicMapCellPosition this)))))))
(define (GeographicMapCellPositionTracking.jclassValue) GeographicMapCellPositionTracking%)

(define (GeographicMapCellPositionTracking.jinit_0 this)
    (set-field! f_currentGeographicMapCellPosition this (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (set-field! f_previousGeographicMapCellPosition this (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (set-field! f_newGeographicMapCellPosition this (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (set-field! f_currentCellType this (GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE))
    (let ()
      (let/ec jreturn (void))))
(define (GeographicMapCellPositionTracking.jnew_0)
  (define this (new GeographicMapCellPositionTracking% [jclass "GeographicMapCellPositionTracking"]))
  (GeographicMapCellPositionTracking.jinit_0 this)
  this)



