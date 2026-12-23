#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2006 AllBinary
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
  "../../../../../../allbinary_java.rkt"
  "./PathFindingNodeCostInfoFactoryBase.rkt")
(provide (all-defined-out))
(provide (all-from-out "./PathFindingNodeCostInfoFactoryBase.rkt"))

(define PathFindingNodeCostInfoFactory%
  (class PathFindingNodeCostInfoFactoryBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactory")
    (define/override (jm_create_5 _geographicMapInterface _goingToGeographicMapCellPosition _geographicMapCellPosition _costFromStart _costToEnd)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_getTotalCost_3 _geographicMapInterface _comingFromGeographicMapCellPosition _geographicMapCellPosition)
    (let ([_geographicMapCellType JR.null][_geographicMapCellType2 JR.null][_raceTrackGeographicMapCellType JR.null][_raceTrackGeographicMapCellType2 JR.null])
      (let/ec jreturn
        (set! _geographicMapCellType (JR.send _geographicMapInterface jm_getCellTypeAt_1 _comingFromGeographicMapCellPosition))
        (set! _geographicMapCellType2 (JR.send _geographicMapInterface jm_getCellTypeAt_1 _geographicMapCellPosition))
        (set! _raceTrackGeographicMapCellType _geographicMapCellType)
        (set! _raceTrackGeographicMapCellType2 _geographicMapCellType2)
        (jreturn (JR.i64 (+ (JR.castIntegral 'LONG (JR.send _raceTrackGeographicMapCellType jm_getTravelCost_0)) (JR.send _raceTrackGeographicMapCellType2 jm_getTravelCost_0)))))))))
(define (PathFindingNodeCostInfoFactory.jclassValue) PathFindingNodeCostInfoFactory%)
(JR.registerType "PathFindingNodeCostInfoFactory" PathFindingNodeCostInfoFactory%)

(JR.registerClass! PathFindingNodeCostInfoFactory% PathFindingNodeCostInfoFactoryBase% #f)

(define (PathFindingNodeCostInfoFactory.jinit_1 this _max)
  (PathFindingNodeCostInfoFactoryBase.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (PathFindingNodeCostInfoFactory.jnew_1 _max)
  (JR.clinitChain PathFindingNodeCostInfoFactoryBase%)
  (define this (new PathFindingNodeCostInfoFactory% [jclass "PathFindingNodeCostInfoFactory"]))
  (PathFindingNodeCostInfoFactory.jinit_1 this _max)
  this)



