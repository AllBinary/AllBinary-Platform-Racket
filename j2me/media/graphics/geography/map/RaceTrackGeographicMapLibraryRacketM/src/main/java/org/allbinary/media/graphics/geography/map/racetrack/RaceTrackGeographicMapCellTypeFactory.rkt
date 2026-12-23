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
;; package org.allbinary.media.graphics.geography.map.racetrack

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.rkt")
(lazy-require ["../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType.rkt" (GeographicMapCellType.jnew_2 GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE)])
(lazy-require ["./RaceTrackGeographicMapCellTypes.rkt" (RaceTrackGeographicMapCellTypes.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.rkt"))

(define RaceTrackGeographicMapCellTypeFactory%
  (class GeographicMapCellTypeFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory")
    (field [f_EMPTY_CELL_TYPE JR.null])
    (field [f_EASY_CELL_TYPE JR.null])
    (field [f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE JR.null])
    (field [f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE JR.null])
    (field [f_TOP_LEFT_TURN_ROAD_CELL_TYPE JR.null])
    (field [f_TOP_RIGHT_TURN_ROAD_CELL_TYPE JR.null])
    (field [f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE JR.null])
    (field [f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE JR.null])
    (field [f_START_LINE_ROAD_CELL_TYPE JR.null])
    (field [f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE JR.null])
    (field [f_FINISH_LINE_ROAD_CELL_TYPE JR.null])
    (define/override (jm_getStartType_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_START_LINE_ROAD_CELL_TYPE this) jm_getType_0)))))
    (define/override (jm_getEndType_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_FINISH_LINE_ROAD_CELL_TYPE this) jm_getType_0)))))
    (define/override (jm_getEmptyType_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_EMPTY_CELL_TYPE this) jm_getType_0)))))
    (define/override (jm_isPath_1 _cellType)
    (let ()
      (let/ec jreturn
        (when (and (not (eq? _cellType (JR.get-field f_EMPTY_CELL_TYPE this))) (not (eq? _cellType (JR.get-field f_EASY_CELL_TYPE this))))
            (begin
            (jreturn #t)))
        (jreturn #f))))))
(define (RaceTrackGeographicMapCellTypeFactory.jclassValue) RaceTrackGeographicMapCellTypeFactory%)
(JR.registerType "RaceTrackGeographicMapCellTypeFactory" RaceTrackGeographicMapCellTypeFactory%)

(JR.registerClass! RaceTrackGeographicMapCellTypeFactory% GeographicMapCellTypeFactory% #f)

(define RaceTrackGeographicMapCellTypeFactory.jcell_instanceC 'jnone)
(define (RaceTrackGeographicMapCellTypeFactory.jstatic_instanceC)
  (JR.clinitChain GeographicMapCellTypeFactory%)
  (when (eq? RaceTrackGeographicMapCellTypeFactory.jcell_instanceC 'jnone) (set! RaceTrackGeographicMapCellTypeFactory.jcell_instanceC (RaceTrackGeographicMapCellTypeFactory.jnew_0)))
  RaceTrackGeographicMapCellTypeFactory.jcell_instanceC)
(define (RaceTrackGeographicMapCellTypeFactory.jsetstatic_instanceC value)
  (JR.clinitChain GeographicMapCellTypeFactory%) (set! RaceTrackGeographicMapCellTypeFactory.jcell_instanceC value))

(define (RaceTrackGeographicMapCellTypeFactory.jinit_0 this)
  (GeographicMapCellTypeFactory.jinit_0 this)
    (set-field! f_EMPTY_CELL_TYPE this (GeographicMapCellType.jnew_2 0 (JR.i32 (- 1))))
    (set-field! f_EASY_CELL_TYPE this (JR.get-field f_EMPTY_CELL_TYPE this))
    
    
    
    
    
    
    
    
    (set-field! f_FINISH_LINE_ROAD_CELL_TYPE this (GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE))
    (let ([_raceTrackGeographicMapCellTypes JR.null])
      (let/ec jreturn
        (set! _raceTrackGeographicMapCellTypes (RaceTrackGeographicMapCellTypes.jm_getInstance_0))
        (JR.set-field! f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE this (JR.get-field f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE _raceTrackGeographicMapCellTypes))
        (JR.set-field! f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE this (JR.get-field f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE _raceTrackGeographicMapCellTypes))
        (JR.set-field! f_TOP_LEFT_TURN_ROAD_CELL_TYPE this (JR.get-field f_TOP_LEFT_TURN_ROAD_CELL_TYPE _raceTrackGeographicMapCellTypes))
        (JR.set-field! f_TOP_RIGHT_TURN_ROAD_CELL_TYPE this (JR.get-field f_TOP_RIGHT_TURN_ROAD_CELL_TYPE _raceTrackGeographicMapCellTypes))
        (JR.set-field! f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE this (JR.get-field f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE _raceTrackGeographicMapCellTypes))
        (JR.set-field! f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE this (JR.get-field f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE _raceTrackGeographicMapCellTypes))
        (JR.set-field! f_START_LINE_ROAD_CELL_TYPE this (JR.get-field f_START_LINE_ROAD_CELL_TYPE _raceTrackGeographicMapCellTypes))
        (JR.set-field! f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE this (JR.get-field f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE _raceTrackGeographicMapCellTypes)))))
(define (RaceTrackGeographicMapCellTypeFactory.jnew_0)
  (JR.clinitChain GeographicMapCellTypeFactory%)
  (define this (new RaceTrackGeographicMapCellTypeFactory% [jclass "RaceTrackGeographicMapCellTypeFactory"]))
  (RaceTrackGeographicMapCellTypeFactory.jinit_0 this)
  this)

(define (RaceTrackGeographicMapCellTypeFactory.jm_getInstance_0)
  (JR.clinitChain GeographicMapCellTypeFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (RaceTrackGeographicMapCellTypeFactory.jstatic_instanceC)))))



