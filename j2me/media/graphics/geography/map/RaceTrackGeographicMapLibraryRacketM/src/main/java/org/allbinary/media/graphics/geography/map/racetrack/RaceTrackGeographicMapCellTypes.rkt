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
  "../../../../../../../allbinary_java.rkt")
(lazy-require ["./RaceTrackGeographicMapCellType.rkt" (RaceTrackGeographicMapCellType.jnew_4)])
(provide (all-defined-out))

(define RaceTrackGeographicMapCellTypes%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypes")
    (field [f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE JR.null])
    (field [f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE JR.null])
    (field [f_TOP_LEFT_TURN_ROAD_CELL_TYPE JR.null])
    (field [f_TOP_RIGHT_TURN_ROAD_CELL_TYPE JR.null])
    (field [f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE JR.null])
    (field [f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE JR.null])
    (field [f_START_LINE_ROAD_CELL_TYPE JR.null])
    (field [f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE JR.null])))
(define (RaceTrackGeographicMapCellTypes.jclassValue) RaceTrackGeographicMapCellTypes%)
(JR.registerType "RaceTrackGeographicMapCellTypes" RaceTrackGeographicMapCellTypes%)

(define RaceTrackGeographicMapCellTypes.jcell_instance 'jnone)
(define (RaceTrackGeographicMapCellTypes.jstatic_instance)
  (when (eq? RaceTrackGeographicMapCellTypes.jcell_instance 'jnone) (set! RaceTrackGeographicMapCellTypes.jcell_instance (RaceTrackGeographicMapCellTypes.jnew_0)))
  RaceTrackGeographicMapCellTypes.jcell_instance)
(define (RaceTrackGeographicMapCellTypes.jsetstatic_instance value) (set! RaceTrackGeographicMapCellTypes.jcell_instance value))

(define (RaceTrackGeographicMapCellTypes.jinit_0 this)
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE this (RaceTrackGeographicMapCellType.jnew_4 "Bottom Left Turn" 1 1 0))
        (JR.set-field! f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE this (RaceTrackGeographicMapCellType.jnew_4 "Bottom Right Turn" 2 1 0))
        (JR.set-field! f_TOP_LEFT_TURN_ROAD_CELL_TYPE this (RaceTrackGeographicMapCellType.jnew_4 "Top Left Turn" 3 1 0))
        (JR.set-field! f_TOP_RIGHT_TURN_ROAD_CELL_TYPE this (RaceTrackGeographicMapCellType.jnew_4 "Top Right Turne" 4 1 0))
        (JR.set-field! f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE this (RaceTrackGeographicMapCellType.jnew_4 "Horizontal Straight" 5 1 0))
        (JR.set-field! f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE this (RaceTrackGeographicMapCellType.jnew_4 "Vertical Straight" 6 1 0))
        (JR.set-field! f_START_LINE_ROAD_CELL_TYPE this (RaceTrackGeographicMapCellType.jnew_4 "Start Line" 7 1 0))
        (JR.set-field! f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE this (RaceTrackGeographicMapCellType.jnew_4 "Finish Line" 8 1 0)))))
(define (RaceTrackGeographicMapCellTypes.jnew_0)
  (define this (new RaceTrackGeographicMapCellTypes% [jclass "RaceTrackGeographicMapCellTypes"]))
  (RaceTrackGeographicMapCellTypes.jinit_0 this)
  this)

(define (RaceTrackGeographicMapCellTypes.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (RaceTrackGeographicMapCellTypes.jstatic_instance)))))



