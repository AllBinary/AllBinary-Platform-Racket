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
  "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType.rkt"))

(define RaceTrackGeographicMapCellType%
  (class GeographicMapCellType%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType")
    (field [f_name JR.null])
    (field [f_travelCost 0])
    (define/public (jm_getTravelCost_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_travelCost this)))))))
(define (RaceTrackGeographicMapCellType.jclassValue) RaceTrackGeographicMapCellType%)
(JR.registerType "RaceTrackGeographicMapCellType" RaceTrackGeographicMapCellType%)

(JR.registerClass! RaceTrackGeographicMapCellType% GeographicMapCellType% #f)

(define (RaceTrackGeographicMapCellType.jinit_4 this _name _type _travelCost _reset)
  (GeographicMapCellType.jinit_2 this _type _reset)
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_name this _name)
        (JR.set-field! f_travelCost this _travelCost))))
(define (RaceTrackGeographicMapCellType.jnew_4 _name _type _travelCost _reset)
  (JR.clinitChain GeographicMapCellType%)
  (define this (new RaceTrackGeographicMapCellType% [jclass "RaceTrackGeographicMapCellType"]))
  (RaceTrackGeographicMapCellType.jinit_4 this _name _type _travelCost _reset)
  this)



