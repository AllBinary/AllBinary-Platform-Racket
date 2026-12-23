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
  "../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/BasePathFindingInfoFactory.rkt"
  "../../../../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_put_3)])
(lazy-require ["../../../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil.rkt" (BasicGeographicMapUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.rkt" (GeographicMapCellTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackRoadsGeographicMapCellHistoryFactory.rkt" (RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/BasicGeographicMapGraph.rkt" (BasicGeographicMapGraph.jnew_1)])
(lazy-require ["../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/BasicGeographicMapPathFinder.rkt" (BasicGeographicMapPathFinder.jnew_1)])
(lazy-require ["../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo.rkt" (PathFindingInfo.jnew_3)])
(lazy-require ["../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfoFactory.rkt" (PathFindingNodeCostInfoFactory.jnew_1)])
(lazy-require ["../../../../../../../../org/allbinary/util/BasicArrayListS.rkt" (BasicArrayListS.jnew_1)])
(lazy-require ["./SimplePathFinderGraphVisitorFactory.rkt" (SimplePathFinderGraphVisitorFactory.jnew_3)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/BasePathFindingInfoFactory.rkt"))

(define PathFindingInfoFactory%
  (class BasePathFindingInfoFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.media.graphics.geography.map.racetrack.PathFindingInfoFactory")
    (field [f_MAX_DIRECTIONS 0])
    (field [f_pathFindingInfo JR.null])
    (field [f_basicGeographicMapGraph JR.null])
    (field [f_basicGeographicMapPathFinder JR.null])
    (field [f_pathFinderGraphVisitorFactoryInterface JR.null])
    (define/override (jm_getInstancePathFindingInfo_2 _geographicMapInterface _mapArray)
    (let ([_pathFindingInfo JR.null])
      (let/ec jreturn
        (set! _pathFindingInfo (PathFindingInfo.jnew_3 (JR.send (JR.get-field f_pathFindingInfo this) jm_getPathFindingNodeCostInfoFactoryInterface_0) (BasicArrayListS.jnew_1 1) (BasicArrayListS.jnew_1 1)))
        (JR.send (RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0) jm_init_0)
        (JR.send this jm_init_3 _geographicMapInterface _pathFindingInfo _mapArray)
        (JR.send (JR.get-field f_basicGeographicMapPathFinder this) jm_init_3 _geographicMapInterface (JR.get-field f_basicGeographicMapGraph this) (JR.send (JR.get-field f_pathFinderGraphVisitorFactoryInterface this) jm_getInstance_1 _geographicMapInterface))
        (JR.send _pathFindingInfo jm_setPathFinder_1 (JR.get-field f_basicGeographicMapPathFinder this))
        (jreturn _pathFindingInfo))))
    (define/override (jm_init_3 _geographicMapInterface _pathFindingInfo _mapArray)
    (let ()
      (let/ec jreturn
        (super jm_init_3 _geographicMapInterface _pathFindingInfo _mapArray)
        (JR.send this jm_buildPathFindingNodes_3 _geographicMapInterface _pathFindingInfo _mapArray))))
    (define/public (jm_buildPathFindingNodesForCellPosition_4 _geographicMapInterface _pathFindingInfo _mapArray _cellPosition)
    (let ([_geographicMapCellPositionFactory JR.null][_cellTypeId JR.null][_geographicMapCellType JR.null][_raceTrackGeographicMapCellType JR.null][_allBinaryTiledLayer JR.null][_pathFindingNodeCostInfoFactoryInterface JR.null][_basicGeographicMapUtil JR.null][_row JR.null][_column JR.null][_goingToGeographicMapCellPosition JR.null][_costFromStart JR.null][_costToEnd JR.null][_index JR.null])
      (let/ec jreturn
        (set! _geographicMapCellPositionFactory (JR.send _geographicMapInterface jm_getGeographicMapCellPositionFactory_0))
        (set! _cellTypeId (vector-ref (vector-ref _mapArray (JR.send _cellPosition jm_getRow_0)) (JR.send _cellPosition jm_getColumn_0)))
        (set! _geographicMapCellType (JR.send (GeographicMapCellTypeFactory.jm_getInstance_0) jm_get_1 (JR.send _geographicMapInterface jm_getCellTypeFromMapCellTypeInt_1 _cellTypeId)))
        (set! _raceTrackGeographicMapCellType _geographicMapCellType)
        (set! _allBinaryTiledLayer (JR.send _geographicMapInterface jm_getAllBinaryTiledLayer_0))
        (set! _pathFindingNodeCostInfoFactoryInterface (JR.send _pathFindingInfo jm_getPathFindingNodeCostInfoFactoryInterface_0))
        (set! _basicGeographicMapUtil (BasicGeographicMapUtil.jm_getInstance_0))
        (set! _row 0)
        (set! _column 0)
        (set! _goingToGeographicMapCellPosition JR.null)
        (set! _costFromStart 0)
        (set! _costToEnd 0)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.get-field f_MAX_DIRECTIONS this))
                (let/ec jcontinue
            (set! _row (JR.send _basicGeographicMapUtil jm_getBorderingRow_2 _index _cellPosition))
            (set! _column (JR.send _basicGeographicMapUtil jm_getBorderingColumn_2 _index _cellPosition))
            (when (and (and (and (< _row (JR.send _allBinaryTiledLayer jm_getRows_0)) (< _column (JR.send _allBinaryTiledLayer jm_getColumns_0))) (>= _row 0)) (>= _column 0))
                (begin
                (set! _goingToGeographicMapCellPosition (JR.send _geographicMapCellPositionFactory jm_getAt_2 _column _row))
                (set! _costFromStart (JR.send _raceTrackGeographicMapCellType jm_getTravelCost_0))
                (set! _costToEnd _costFromStart)
                (JR.send _pathFindingNodeCostInfoFactoryInterface jm_create_5 _geographicMapInterface _goingToGeographicMapCellPosition _cellPosition _costFromStart _costToEnd))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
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
  (when (eq? PathFindingInfoFactory.jcell_instance 'jnone) (set! PathFindingInfoFactory.jcell_instance JR.null))
  PathFindingInfoFactory.jcell_instance)
(define (PathFindingInfoFactory.jsetstatic_instance value)
  (JR.clinitChain BasePathFindingInfoFactory%) (set! PathFindingInfoFactory.jcell_instance value))

(define (PathFindingInfoFactory.jinit_2 this _pathFinderGraphVisitorFactoryInterface _max)
  (BasePathFindingInfoFactory.jinit_0 this)
    (set-field! f_MAX_DIRECTIONS this 4)
    
    
    
    
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (PreLogUtil.jm_put_3 "Using Dynamic Path Finding" this (JR.get-field f_GET_INSTANCE _commonStrings))
        (JR.set-field! f_basicGeographicMapPathFinder this (BasicGeographicMapPathFinder.jnew_1 _max))
        (JR.set-field! f_pathFindingInfo this (PathFindingInfo.jnew_3 (PathFindingNodeCostInfoFactory.jnew_1 _max) (BasicArrayListS.jnew_1 1) (BasicArrayListS.jnew_1 1)))
        (JR.set-field! f_basicGeographicMapGraph this (BasicGeographicMapGraph.jnew_1 (JR.send (JR.get-field f_pathFindingInfo this) jm_getPathFindingNodeCostInfoFactoryInterface_0)))
        (JR.set-field! f_pathFinderGraphVisitorFactoryInterface this _pathFinderGraphVisitorFactoryInterface))))
(define (PathFindingInfoFactory.jnew_2 _pathFinderGraphVisitorFactoryInterface _max)
  (JR.clinitChain BasePathFindingInfoFactory%)
  (define this (new PathFindingInfoFactory% [jclass "PathFindingInfoFactory"]))
  (PathFindingInfoFactory.jinit_2 this _pathFinderGraphVisitorFactoryInterface _max)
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
        (set! PathFindingInfoFactory.jcell_instance (PathFindingInfoFactory.jnew_2 (SimplePathFinderGraphVisitorFactory.jnew_3 1 1 (Integer.jstatic_MAX_VALUE)) _max)))))



