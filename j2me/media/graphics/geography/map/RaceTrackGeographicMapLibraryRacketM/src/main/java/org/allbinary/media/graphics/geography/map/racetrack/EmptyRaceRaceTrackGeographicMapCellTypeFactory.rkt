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
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfoData.rkt" (PathFindingNodeCostInfoData.jm_getInstance_0)])
(lazy-require ["./RaceTrackGeographicMapCellType.rkt" (RaceTrackGeographicMapCellType.jnew_4)])
(provide (all-defined-out))
(provide (all-from-out "./RaceTrackGeographicMapCellTypeFactory.rkt"))

(define EmptyRaceRaceTrackGeographicMapCellTypeFactory%
  (class RaceTrackGeographicMapCellTypeFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.EmptyRaceRaceTrackGeographicMapCellTypeFactory")))
(define (EmptyRaceRaceTrackGeographicMapCellTypeFactory.jclassValue) EmptyRaceRaceTrackGeographicMapCellTypeFactory%)
(JR.registerType "EmptyRaceRaceTrackGeographicMapCellTypeFactory" EmptyRaceRaceTrackGeographicMapCellTypeFactory%)

(JR.registerClass! EmptyRaceRaceTrackGeographicMapCellTypeFactory% RaceTrackGeographicMapCellTypeFactory% #f)

(define EmptyRaceRaceTrackGeographicMapCellTypeFactory.jcell_instanceC 'jnone)
(define (EmptyRaceRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC)
  (JR.clinitChain RaceTrackGeographicMapCellTypeFactory%)
  (when (eq? EmptyRaceRaceTrackGeographicMapCellTypeFactory.jcell_instanceC 'jnone) (set! EmptyRaceRaceTrackGeographicMapCellTypeFactory.jcell_instanceC (EmptyRaceRaceTrackGeographicMapCellTypeFactory.jnew_0)))
  EmptyRaceRaceTrackGeographicMapCellTypeFactory.jcell_instanceC)
(define (EmptyRaceRaceTrackGeographicMapCellTypeFactory.jsetstatic_instanceC value)
  (JR.clinitChain RaceTrackGeographicMapCellTypeFactory%) (set! EmptyRaceRaceTrackGeographicMapCellTypeFactory.jcell_instanceC value))

(define (EmptyRaceRaceTrackGeographicMapCellTypeFactory.jinit_0 this)
  (RaceTrackGeographicMapCellTypeFactory.jinit_0 this)
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (JR.set-field! f_EMPTY_CELL_TYPE this (RaceTrackGeographicMapCellType.jnew_4 (JR.get-field f_EMPTY _commonStrings) 0 (JR.get-field f_MAX_NODE_COST (PathFindingNodeCostInfoData.jm_getInstance_0)) 1))
        (JR.set-field! f_EASY_CELL_TYPE this (RaceTrackGeographicMapCellType.jnew_4 "Easy" 19 1 0))
        (JR.set-field! f_FINISH_LINE_ROAD_CELL_TYPE this (JR.get-field f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE this)))))
(define (EmptyRaceRaceTrackGeographicMapCellTypeFactory.jnew_0)
  (JR.clinitChain RaceTrackGeographicMapCellTypeFactory%)
  (define this (new EmptyRaceRaceTrackGeographicMapCellTypeFactory% [jclass "EmptyRaceRaceTrackGeographicMapCellTypeFactory"]))
  (EmptyRaceRaceTrackGeographicMapCellTypeFactory.jinit_0 this)
  this)

(define (EmptyRaceRaceTrackGeographicMapCellTypeFactory.jm_getInstance_0)
  (JR.clinitChain RaceTrackGeographicMapCellTypeFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (EmptyRaceRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC)))))



