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

(define NormalRaceTrackGeographicMapCellTypeFactory%
  (class RaceTrackGeographicMapCellTypeFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.NormalRaceTrackGeographicMapCellTypeFactory")))
(define (NormalRaceTrackGeographicMapCellTypeFactory.jclassValue) NormalRaceTrackGeographicMapCellTypeFactory%)
(JR.registerType "NormalRaceTrackGeographicMapCellTypeFactory" NormalRaceTrackGeographicMapCellTypeFactory%)

(JR.registerClass! NormalRaceTrackGeographicMapCellTypeFactory% RaceTrackGeographicMapCellTypeFactory% #f)

(define NormalRaceTrackGeographicMapCellTypeFactory.jcell_instanceC 'jnone)
(define (NormalRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC)
  (JR.clinitChain RaceTrackGeographicMapCellTypeFactory%)
  (when (eq? NormalRaceTrackGeographicMapCellTypeFactory.jcell_instanceC 'jnone) (set! NormalRaceTrackGeographicMapCellTypeFactory.jcell_instanceC (NormalRaceTrackGeographicMapCellTypeFactory.jnew_0)))
  NormalRaceTrackGeographicMapCellTypeFactory.jcell_instanceC)
(define (NormalRaceTrackGeographicMapCellTypeFactory.jsetstatic_instanceC value)
  (JR.clinitChain RaceTrackGeographicMapCellTypeFactory%) (set! NormalRaceTrackGeographicMapCellTypeFactory.jcell_instanceC value))

(define (NormalRaceTrackGeographicMapCellTypeFactory.jinit_0 this)
  (RaceTrackGeographicMapCellTypeFactory.jinit_0 this)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_EMPTY_CELL_TYPE this (JR.get-field f_EMPTY_CELL_TYPE (EmptyRaceRaceTrackGeographicMapCellTypeFactory.jm_getInstance_0)))
        (JR.set-field! f_EASY_CELL_TYPE this (JR.get-field f_EMPTY_CELL_TYPE this))
        (JR.set-field! f_FINISH_LINE_ROAD_CELL_TYPE this (JR.get-field f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE this)))))
(define (NormalRaceTrackGeographicMapCellTypeFactory.jnew_0)
  (JR.clinitChain RaceTrackGeographicMapCellTypeFactory%)
  (define this (new NormalRaceTrackGeographicMapCellTypeFactory% [jclass "NormalRaceTrackGeographicMapCellTypeFactory"]))
  (NormalRaceTrackGeographicMapCellTypeFactory.jinit_0 this)
  this)

(define (NormalRaceTrackGeographicMapCellTypeFactory.jm_getInstance_0)
  (JR.clinitChain RaceTrackGeographicMapCellTypeFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (NormalRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC)))))



