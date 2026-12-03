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
  "./RaceTrackGeographicMapCellTypeFactory.rkt")
(lazy-require ["./EmptyRaceRaceTrackGeographicMapCellTypeFactory.rkt" (EmptyRaceRaceTrackGeographicMapCellTypeFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./RaceTrackGeographicMapCellTypeFactory.rkt"))

(define CloseLoopRaceTrackGeographicMapCellTypeFactory%
  (class RaceTrackGeographicMapCellTypeFactory%
    (super-new)))
(define (CloseLoopRaceTrackGeographicMapCellTypeFactory.jclassValue) CloseLoopRaceTrackGeographicMapCellTypeFactory%)

(define CloseLoopRaceTrackGeographicMapCellTypeFactory.jcell_instanceC 'jnone)
(define (CloseLoopRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC)
  (when (eq? CloseLoopRaceTrackGeographicMapCellTypeFactory.jcell_instanceC 'jnone) (set! CloseLoopRaceTrackGeographicMapCellTypeFactory.jcell_instanceC (CloseLoopRaceTrackGeographicMapCellTypeFactory.jnew_0)))
  CloseLoopRaceTrackGeographicMapCellTypeFactory.jcell_instanceC)
(define (CloseLoopRaceTrackGeographicMapCellTypeFactory.jsetstatic_instanceC value) (set! CloseLoopRaceTrackGeographicMapCellTypeFactory.jcell_instanceC value))

(define (CloseLoopRaceTrackGeographicMapCellTypeFactory.jinit_0 this)
  (RaceTrackGeographicMapCellTypeFactory.jinit_0 this)
    (let ()
      (let/ec jreturn
        (set-field! f_EMPTY_CELL_TYPE this (get-field f_EMPTY_CELL_TYPE (EmptyRaceRaceTrackGeographicMapCellTypeFactory.jm_getInstance_0)))
        (set-field! f_EASY_CELL_TYPE this (get-field f_EMPTY_CELL_TYPE this))
        (set-field! f_FINISH_LINE_ROAD_CELL_TYPE this (get-field f_START_LINE_ROAD_CELL_TYPE this)))))
(define (CloseLoopRaceTrackGeographicMapCellTypeFactory.jnew_0)
  (define this (new CloseLoopRaceTrackGeographicMapCellTypeFactory% [jclass "CloseLoopRaceTrackGeographicMapCellTypeFactory"]))
  (CloseLoopRaceTrackGeographicMapCellTypeFactory.jinit_0 this)
  this)

(define (CloseLoopRaceTrackGeographicMapCellTypeFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (CloseLoopRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC)))))



