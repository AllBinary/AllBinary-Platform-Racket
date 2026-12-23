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
;; package org.allbinary.media.graphics.geography.pathfinding

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.rkt" (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)])
(provide (all-defined-out))

(define GeographicMapCellPathHistoryInfo%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.pathfinding.GeographicMapCellPathHistoryInfo")
    (field [f_previousGeographicMapCellPosition JR.null])
    (field [f_previousOnPathGeographicMapCellPosition JR.null])
    (field [f_nextUnvisitedOnPathGeographicMapCellPosition JR.null])
    (field [f_nextOnPathGeographicMapCellPosition JR.null])
    (field [f_nextChosenOnPathGeographicMapCellPosition JR.null])
    (define/public (jm_getPreviousGeographicMapCellPosition_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_previousGeographicMapCellPosition this)))))
    (define/public (jm_setPreviousGeographicMapCellPosition_1 _previousGeographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_previousGeographicMapCellPosition this _previousGeographicMapCellPosition))))
    (define/public (jm_getPreviousOnPathGeographicMapCellPosition_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_previousOnPathGeographicMapCellPosition this)))))
    (define/public (jm_setPreviousOnPathGeographicMapCellPosition_1 _previousOnPathGeographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_previousOnPathGeographicMapCellPosition this _previousOnPathGeographicMapCellPosition))))
    (define/public (jm_getNextUnvisitedOnPathGeographicMapCellPosition_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_nextUnvisitedOnPathGeographicMapCellPosition this)))))
    (define/public (jm_setNextUnvisitedOnPathGeographicMapCellPosition_1 _nextUnvisitedOnPathGeographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_nextUnvisitedOnPathGeographicMapCellPosition this _nextUnvisitedOnPathGeographicMapCellPosition))))
    (define/public (jm_getNextOnPathGeographicMapCellPosition_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_nextOnPathGeographicMapCellPosition this)))))
    (define/public (jm_setNextOnPathGeographicMapCellPosition_1 _nextOnPathGeographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_nextOnPathGeographicMapCellPosition this _nextOnPathGeographicMapCellPosition))))
    (define/public (jm_getNextChosenOnPathGeographicMapCellPosition_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_nextChosenOnPathGeographicMapCellPosition this)))))
    (define/public (jm_setNextChosenOnPathGeographicMapCellPosition_1 _nextChosenOnPathGeographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_nextChosenOnPathGeographicMapCellPosition this _nextChosenOnPathGeographicMapCellPosition))))))
(define (GeographicMapCellPathHistoryInfo.jclassValue) GeographicMapCellPathHistoryInfo%)
(JR.registerType "GeographicMapCellPathHistoryInfo" GeographicMapCellPathHistoryInfo%)

(define (GeographicMapCellPathHistoryInfo.jinit_0 this)
    (set-field! f_previousGeographicMapCellPosition this (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (set-field! f_previousOnPathGeographicMapCellPosition this (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (set-field! f_nextUnvisitedOnPathGeographicMapCellPosition this (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (set-field! f_nextOnPathGeographicMapCellPosition this (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (set-field! f_nextChosenOnPathGeographicMapCellPosition this (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
  (void))
(define (GeographicMapCellPathHistoryInfo.jnew_0)
  (define this (new GeographicMapCellPathHistoryInfo% [jclass "GeographicMapCellPathHistoryInfo"]))
  (GeographicMapCellPathHistoryInfo.jinit_0 this)
  this)



