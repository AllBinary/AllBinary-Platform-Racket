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
  "./BasePathFinderGraphVisitor.rkt")
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil.rkt" (BasicGeographicMapUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./BasePathFinderGraphVisitor.rkt"))

(define PathFinderGraphHackVisitor%
  (class BasePathFinderGraphVisitor%
    (super-new)
    (field [f_logUtil JR.null])
    (define/override (jm_visit_3 _graph _startPathFindingNodeList _endPathFindingNodeList)
    (let ()
      (let/ec jreturn
        (send this jm_fixStart_2 _graph _startPathFindingNodeList)
        (send this jm_fixEnd_2 _graph _endPathFindingNodeList)
        (send this jm_fixOverPassEdges_1 _graph))))
    (define/public (jm_fixStart_2 _graph _startPathFindingNodeList)
    (let ([_geographicMapCellPositionFactory JR.null][_tiledLayer JR.null][_startPathFindingNode JR.null][_geographicMapCellPosition JR.null][_column JR.null][_row JR.null][_nextRow JR.null][_geographicMapCellPositionNeighbor JR.null][_index JR.null])
      (let/ec jreturn
        (set! _geographicMapCellPositionFactory (JR.className (get-field f_geographicMapInterface this)))
        (set! _tiledLayer (JR.className (get-field f_geographicMapInterface this)))
        (begin
            (set! _index (JR.i32 (- (send _startPathFindingNodeList jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _startPathFindingNode (send _startPathFindingNodeList jm_get_1 _index))
            (set! _geographicMapCellPosition (get-field f_geographicMapCellPosition _startPathFindingNode))
            (set! _column (send _geographicMapCellPosition jm_getColumn_0))
            (set! _row (send _geographicMapCellPosition jm_getRow_0))
            (set! _nextRow (JR.i32 (+ _row 1)))
            (when (send _tiledLayer jm_isOnTileLayer_2 _column _nextRow)
                (begin
                (set! _geographicMapCellPositionNeighbor (send _geographicMapCellPositionFactory jm_getAt_2 _column _nextRow))
                (send _graph jm_removeEdge_2 _geographicMapCellPosition _geographicMapCellPositionNeighbor))))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))
    (define/public (jm_fixEnd_2 _graph _endPathFindingNodeList)
    (let ([_geographicMapCellPositionFactory JR.null][_tiledLayer JR.null][_endPathFindingNode JR.null][_geographicMapCellPosition JR.null][_column JR.null][_row JR.null][_nextRow JR.null][_geographicMapCellPositionNeighbor JR.null][_index JR.null])
      (let/ec jreturn
        (set! _geographicMapCellPositionFactory (JR.className (get-field f_geographicMapInterface this)))
        (set! _tiledLayer (JR.className (get-field f_geographicMapInterface this)))
        (begin
            (set! _index (JR.i32 (- (send _endPathFindingNodeList jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _endPathFindingNode (send _endPathFindingNodeList jm_get_1 _index))
            (set! _geographicMapCellPosition (get-field f_geographicMapCellPosition _endPathFindingNode))
            (send _graph jm_addVertex_1 _geographicMapCellPosition)
            (set! _column (send _geographicMapCellPosition jm_getColumn_0))
            (set! _row (send _geographicMapCellPosition jm_getRow_0))
            (set! _nextRow (JR.i32 (+ _row 1)))
            (when (send _tiledLayer jm_isOnTileLayer_2 _column _nextRow)
                (begin
                (set! _geographicMapCellPositionNeighbor (send _geographicMapCellPositionFactory jm_getAt_2 _column _nextRow))
                (send _graph jm_addEdge_2 _geographicMapCellPosition _geographicMapCellPositionNeighbor))))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))
    (define/public (jm_fixOverPassEdges_1 _graph)
    (let ([_geographicMapCellPositionFactory JR.null][_raceTrackGeographicMap JR.null][_CellPositionArray JR.null][_overPassGeographicMapCellPosition JR.null][_underPassGeographicMapCellPosition JR.null][_rightUnderPassGeographicMapCellPosition JR.null][_leftUnderPassGeographicMapCellPosition JR.null][_index JR.null])
      (let/ec jreturn
        (set! _geographicMapCellPositionFactory (JR.className (get-field f_geographicMapInterface this)))
        (set! _raceTrackGeographicMap (get-field f_geographicMapInterface this))
        (set! _CellPositionArray (JR.className (send _raceTrackGeographicMap jm_getRaceTrackData_0)))
        (begin
            (set! _index (JR.i32 (- (JR.length _CellPositionArray) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _overPassGeographicMapCellPosition (vector-ref _CellPositionArray _index))
            (send (get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat "Fixing Over Pass: " (JR.str (send _overPassGeographicMapCellPosition jm_getColumn_0))) ", ") (JR.str (send _overPassGeographicMapCellPosition jm_getRow_0))) this "fixOverPassEdges")
            (set! _underPassGeographicMapCellPosition (send _geographicMapCellPositionFactory jm_getAt_2 (send _overPassGeographicMapCellPosition jm_getColumn_0) (send _overPassGeographicMapCellPosition jm_getRow_0)))
            (set! _rightUnderPassGeographicMapCellPosition (send _geographicMapCellPositionFactory jm_getAt_2 (JR.i32 (+ (send _overPassGeographicMapCellPosition jm_getColumn_0) 1)) (send _overPassGeographicMapCellPosition jm_getRow_0)))
            (set! _leftUnderPassGeographicMapCellPosition (send _geographicMapCellPositionFactory jm_getAt_2 (JR.i32 (- (send _overPassGeographicMapCellPosition jm_getColumn_0) 1)) (send _overPassGeographicMapCellPosition jm_getRow_0)))
            (send _graph jm_removeEdge_2 _underPassGeographicMapCellPosition _rightUnderPassGeographicMapCellPosition)
            (send _graph jm_removeEdge_2 _underPassGeographicMapCellPosition _leftUnderPassGeographicMapCellPosition)
            (send _graph jm_addVertex_1 _overPassGeographicMapCellPosition)
            (send _graph jm_addEdge_2 _overPassGeographicMapCellPosition _rightUnderPassGeographicMapCellPosition)
            (send _graph jm_addEdge_2 _overPassGeographicMapCellPosition _leftUnderPassGeographicMapCellPosition))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))
    (define/override (jm_fixPath_3 _startPathFindingNodeList _endPathFindingNodeList _pathList)
    (let ([_endPathFindingNode JR.null][_startPathFindingNode JR.null][_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.i32 (- (send _startPathFindingNodeList jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _endPathFindingNode (send _endPathFindingNodeList jm_get_1 _index))
            (set! _startPathFindingNode (send _startPathFindingNodeList jm_get_1 _index))
            (when (send (BasicGeographicMapUtil.jm_getInstance_0) jm_isSameCellPosition_2 (get-field f_geographicMapCellPosition _startPathFindingNode) (get-field f_geographicMapCellPosition _endPathFindingNode))
                (begin
                (when (send _pathList jm_remove_1 (get-field f_geographicMapCellPosition _endPathFindingNode))
                    (begin
                    (send _pathList jm_remove_1 (get-field f_geographicMapCellPosition _startPathFindingNode))
                    (send _pathList jm_addAt_2 0 (get-field f_geographicMapCellPosition _startPathFindingNode)))))))
                (set! _index (JR.i32 (- _index 1))) (jloop)))))
        (send this jm_removeOverPassEdges_1 _pathList))))
    (define/public (jm_removeOverPassEdges_1 _pathList)
    (let ([_geographicMapCellPositionFactory JR.null][_raceTrackGeographicMap JR.null][_CellPositionArray JR.null][_overPassGeographicMapCellPosition JR.null][_underPassGeographicMapCellPosition JR.null][_indexOf JR.null][_index JR.null])
      (let/ec jreturn
        (set! _geographicMapCellPositionFactory (JR.className (get-field f_geographicMapInterface this)))
        (set! _raceTrackGeographicMap (get-field f_geographicMapInterface this))
        (set! _CellPositionArray (JR.className (send _raceTrackGeographicMap jm_getRaceTrackData_0)))
        (begin
            (set! _index (JR.i32 (- (JR.length _CellPositionArray) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _overPassGeographicMapCellPosition (vector-ref _CellPositionArray _index))
            (set! _underPassGeographicMapCellPosition (send _geographicMapCellPositionFactory jm_getAt_2 (send _overPassGeographicMapCellPosition jm_getColumn_0) (send _overPassGeographicMapCellPosition jm_getRow_0)))
            (set! _indexOf (send _pathList jm_indexOf_1 _overPassGeographicMapCellPosition))
            (when (not (= _indexOf (JR.i32 (- 1))))
                (begin
                (send _pathList jm_set_2 _indexOf _underPassGeographicMapCellPosition))))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))
    (define/override (jm_isValid_1 _graphPath)
    (let ()
      (let/ec jreturn
        (if (and (and (> (JR.className (send _graphPath jm_getEdgeList_0)) (get-field f_edgeMinimum this)) (< (send _graphPath jm_getWeight_0) (get-field f_maxPathWeight this))) (> (send _graphPath jm_getWeight_0) (get-field f_minPathWeight this)))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))))
(define (PathFinderGraphHackVisitor.jclassValue) PathFinderGraphHackVisitor%)

(JR.registerClass! PathFinderGraphHackVisitor% BasePathFinderGraphVisitor% #f)

(define (PathFinderGraphHackVisitor.jinit_4 this _geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight)
  (BasePathFinderGraphVisitor.jinit_4 this _geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (PathFinderGraphHackVisitor.jnew_4 _geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight)
  (JR.clinitChain BasePathFinderGraphVisitor%)
  (define this (new PathFinderGraphHackVisitor% [jclass "PathFinderGraphHackVisitor"]))
  (PathFinderGraphHackVisitor.jinit_4 this _geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight)
  this)



