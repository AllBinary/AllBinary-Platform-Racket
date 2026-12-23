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
(lazy-require ["../../../../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define RaceTrackStartPointUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackStartPointUtil")))
(define (RaceTrackStartPointUtil.jclassValue) RaceTrackStartPointUtil%)
(JR.registerType "RaceTrackStartPointUtil" RaceTrackStartPointUtil%)

(define (RaceTrackStartPointUtil.jinit_0 this)
  (void))
(define (RaceTrackStartPointUtil.jnew_0)
  (define this (new RaceTrackStartPointUtil% [jclass "RaceTrackStartPointUtil"]))
  (RaceTrackStartPointUtil.jinit_0 this)
  this)

(define (RaceTrackStartPointUtil.jm_get_3 _geographicMapInterface _pathFindingInfo _index)
    (let ([_list JR.null][_startPathFindingNode JR.null][_geographicMapCellPosition JR.null][_point JR.null])
      (let/ec jreturn
        (set! _list (JR.send _pathFindingInfo jm_getStartPathFindingNodeList_0))
        (set! _startPathFindingNode (JR.send _list jm_get_1 _index))
        (set! _geographicMapCellPosition (JR.get-field f_geographicMapCellPosition _startPathFindingNode))
        (set! _point (JR.send _geographicMapCellPosition jm_getPoint_0))
        (jreturn (JR.send (PointFactory.jm_getInstance_0) jm_createXY_2 (JR.send _point jm_getX_0) (JR.i32 (+ (JR.send _point jm_getY_0) (JR.send (JR.send _geographicMapInterface jm_getAllBinaryTiledLayer_0) jm_getHalfCellHeight_0))))))))



