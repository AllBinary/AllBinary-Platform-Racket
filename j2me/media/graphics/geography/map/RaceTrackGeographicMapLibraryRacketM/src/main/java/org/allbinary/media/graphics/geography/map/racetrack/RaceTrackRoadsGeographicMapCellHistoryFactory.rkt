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
(lazy-require ["../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellHistory.rkt" (GeographicMapCellHistory.jnew_0)])
(provide (all-defined-out))

(define RaceTrackRoadsGeographicMapCellHistoryFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackRoadsGeographicMapCellHistoryFactory")))
(define (RaceTrackRoadsGeographicMapCellHistoryFactory.jclassValue) RaceTrackRoadsGeographicMapCellHistoryFactory%)
(JR.registerType "RaceTrackRoadsGeographicMapCellHistoryFactory" RaceTrackRoadsGeographicMapCellHistoryFactory%)

(define RaceTrackRoadsGeographicMapCellHistoryFactory.jcell_geographicMapCellHistory 'jnone)
(define (RaceTrackRoadsGeographicMapCellHistoryFactory.jstatic_geographicMapCellHistory)
  (when (eq? RaceTrackRoadsGeographicMapCellHistoryFactory.jcell_geographicMapCellHistory 'jnone) (set! RaceTrackRoadsGeographicMapCellHistoryFactory.jcell_geographicMapCellHistory (GeographicMapCellHistory.jnew_0)))
  RaceTrackRoadsGeographicMapCellHistoryFactory.jcell_geographicMapCellHistory)
(define (RaceTrackRoadsGeographicMapCellHistoryFactory.jsetstatic_geographicMapCellHistory value) (set! RaceTrackRoadsGeographicMapCellHistoryFactory.jcell_geographicMapCellHistory value))

(define (RaceTrackRoadsGeographicMapCellHistoryFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (RaceTrackRoadsGeographicMapCellHistoryFactory.jnew_0)
  (define this (new RaceTrackRoadsGeographicMapCellHistoryFactory% [jclass "RaceTrackRoadsGeographicMapCellHistoryFactory"]))
  (RaceTrackRoadsGeographicMapCellHistoryFactory.jinit_0 this)
  this)

(define (RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (RaceTrackRoadsGeographicMapCellHistoryFactory.jstatic_geographicMapCellHistory)))))



