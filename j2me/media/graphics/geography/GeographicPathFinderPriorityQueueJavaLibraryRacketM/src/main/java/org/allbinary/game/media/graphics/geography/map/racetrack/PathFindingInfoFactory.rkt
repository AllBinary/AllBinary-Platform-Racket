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
;; package org.allbinary.game.media.graphics.geography.map.racetrack

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/BasePathFindingInfoFactory.rkt")
(lazy-require ["../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackRoadsGeographicMapCellHistoryFactory.rkt" (RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFinder.rkt" (PathFinder.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo.rkt" (PathFindingInfo.jnew_3)])
(lazy-require ["../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfoFactory.rkt" (PathFindingNodeCostInfoFactory.jnew_1)])
(lazy-require ["../../../../../../../../org/allbinary/util/BasicArrayListS.rkt" (BasicArrayListS.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/BasePathFindingInfoFactory.rkt"))

;1.4.2
(define PathFindingInfoFactory%
  (class BasePathFindingInfoFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.media.graphics.geography.map.racetrack.PathFindingInfoFactory")
    (field [f_pathFindingInfo JR.null])
    (field [f_pathFinder JR.null])
    (define/override (jm_getInstancePathFindingInfo_2 _geographicMapInterface _mapArray)
    (let ([_pathFindingInfo JR.null])
      (let/ec jreturn
        (set! _pathFindingInfo (PathFindingInfo.jnew_3 (JR.send (JR.get-field f_pathFindingInfo this) jm_getPathFindingNodeCostInfoFactoryInterface_0) (BasicArrayListS.jnew_1 1) (BasicArrayListS.jnew_1 1)))
        (JR.send (RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0) jm_init_0)
        (JR.send this jm_init_3 _geographicMapInterface _pathFindingInfo _mapArray)
        (JR.send (JR.get-field f_pathFinder this) jm_init_1 _geographicMapInterface)
        (JR.send _pathFindingInfo jm_setPathFinder_1 (JR.get-field f_pathFinder this))
        (jreturn _pathFindingInfo))))
    (define/override (jm_init_3 _geographicMapInterface _pathFindingInfo _mapArray)
    (let ()
      (let/ec jreturn
        (super jm_init_3 _geographicMapInterface _pathFindingInfo _mapArray)
        (JR.send this jm_buildPathFindingNodes_3 _geographicMapInterface _pathFindingInfo _mapArray))))
    (define/public (jm_buildPathFindingNodesForCellPosition_4 _geographicMapInterface _pathFindingInfo _mapArray _cellPosition)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_buildPathFindingNodes_3 _geographicMapInterface _pathFindingInfo _mapArray)
    (let ([_geographicMapCellPositionFactory JR.null][_allBinaryTiledLayer JR.null][_totalColumns JR.null][_totalRows JR.null][_row JR.null][_column JR.null])
      (let/ec jreturn
        (set! _geographicMapCellPositionFactory (JR.send _geographicMapInterface jm_getGeographicMapCellPositionFactory_0))
        (set! _allBinaryTiledLayer (JR.send _geographicMapInterface jm_getAllBinaryTiledLayer_0))
        (set! _totalColumns (JR.send _allBinaryTiledLayer jm_getColumns_0))
        (set! _totalRows (JR.send _allBinaryTiledLayer jm_getRows_0))
        (begin
            (set! _column 0)
            (let/ec jbreak (let jloop () (when (< _column _totalColumns)
                (let/ec jcontinue
            (begin
                (set! _row 0)
                (let/ec jbreak (let jloop () (when (< _row _totalRows)
                    (let/ec jcontinue
                (JR.send this jm_buildPathFindingNodesForCellPosition_4 _geographicMapInterface _pathFindingInfo _mapArray (JR.send _geographicMapCellPositionFactory jm_getAt_2 _column _row)))
                    (set! _row (JR.i32 (+ _row 1))) (jloop))))))
                (set! _column (JR.i32 (+ _column 1))) (jloop))))))))))
(define (PathFindingInfoFactory.jclassValue) PathFindingInfoFactory%)
(JR.registerType "PathFindingInfoFactory" PathFindingInfoFactory%)

(JR.registerClass! PathFindingInfoFactory% BasePathFindingInfoFactory% #f)

(define PathFindingInfoFactory.jcell_instance 'jnone)
(define (PathFindingInfoFactory.jstatic_instance)
  (JR.clinitChain BasePathFindingInfoFactory%)
  (when (eq? PathFindingInfoFactory.jcell_instance 'jnone) (set! PathFindingInfoFactory.jcell_instance (PathFindingInfoFactory.jnew_0)))
  PathFindingInfoFactory.jcell_instance)
(define (PathFindingInfoFactory.jsetstatic_instance value)
  (JR.clinitChain BasePathFindingInfoFactory%) (set! PathFindingInfoFactory.jcell_instance value))

(define PathFindingInfoFactory.jcell_MAX 'jnone)
(define (PathFindingInfoFactory.jstatic_MAX)
  (JR.clinitChain BasePathFindingInfoFactory%)
  (when (eq? PathFindingInfoFactory.jcell_MAX 'jnone) (set! PathFindingInfoFactory.jcell_MAX 32768))
  PathFindingInfoFactory.jcell_MAX)
(define (PathFindingInfoFactory.jsetstatic_MAX value)
  (JR.clinitChain BasePathFindingInfoFactory%) (set! PathFindingInfoFactory.jcell_MAX value))

(define (PathFindingInfoFactory.jinit_0 this)
  (BasePathFindingInfoFactory.jinit_0 this)
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_pathFindingInfo this (PathFindingInfo.jnew_3 (PathFindingNodeCostInfoFactory.jnew_1 (PathFindingInfoFactory.jstatic_MAX)) (BasicArrayListS.jnew_1 1) (BasicArrayListS.jnew_1 1)))
        (JR.set-field! f_pathFinder this (PathFinder.jnew_0)))))
(define (PathFindingInfoFactory.jnew_0)
  (JR.clinitChain BasePathFindingInfoFactory%)
  (define this (new PathFindingInfoFactory% [jclass "PathFindingInfoFactory"]))
  (PathFindingInfoFactory.jinit_0 this)
  this)

(define (PathFindingInfoFactory.jm_getInstance_0)
  (JR.clinitChain BasePathFindingInfoFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (PathFindingInfoFactory.jstatic_instance)))))

(define (PathFindingInfoFactory.jm_initMax_1 _max)
  (JR.clinitChain BasePathFindingInfoFactory%)
    (let ()
      (let/ec jreturn
        (set! PathFindingInfoFactory.jcell_MAX _max))))



