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
  "../../../../../../allbinary_java.rkt"
  "./GeographicPathFinderBase.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/math/MathUtil.rkt" (MathUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/util/ABHashSet.rkt" (ABHashSet.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/util/ABPriorityQueue.rkt" (ABPriorityQueue.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListUtil.rkt" (BasicArrayListUtil.jm_getInstance_0)])
(lazy-require ["./PathFindingNodeCost.rkt" (PathFindingNodeCost.jnew_3 PathFindingNodeCost.jstatic_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY)])
(lazy-require ["./PathFindingNodeCostInfo.rkt" (PathFindingNodeCostInfo.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "./GeographicPathFinderBase.rkt"))

(define PathFinder%
  (class GeographicPathFinderBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.pathfinding.PathFinder")
    (field [f_logUtil JR.null])
    (field [f_basicArrayListUtil JR.null])
    (field [f_mathUtil JR.null])
    (field [f_openPriorityQueue JR.null])
    (field [f_closedSet JR.null])
    (field [f_geographicMapInterface JR.null])
    (field [f_costArray JR.null])
    (define/public (jm_init_1 _geographicMapInterface)
    (let ([_tiledLayer JR.null][_basicGeographicMapCellPositionFactory JR.null][_node JR.null][_sizeX JR.null][_sizeY JR.null][_geographicMapCellType JR.null][_raceTrackGeographicMapCellType JR.null][_row JR.null][_column JR.null])
      (let/ec jreturn
        (JR.set-field! f_geographicMapInterface this _geographicMapInterface)
        (set! _tiledLayer (JR.send _geographicMapInterface jm_getAllBinaryTiledLayer_0))
        (JR.set-field! f_costArray this (JR.newArray JR.null (JR.send _tiledLayer jm_getColumns_0) (JR.send _tiledLayer jm_getRows_0)))
        (set! _basicGeographicMapCellPositionFactory (JR.send _geographicMapInterface jm_getGeographicMapCellPositionFactory_0))
        (set! _node JR.null)
        (set! _sizeX (JR.length (JR.get-field f_costArray this)))
        (set! _sizeY (JR.length (vector-ref (JR.get-field f_costArray this) 0)))
        (begin
            (set! _column 0)
            (let/ec jbreak (let jloop () (when (< _column _sizeX)
                (let/ec jcontinue
            (begin
                (set! _row 0)
                (let/ec jbreak (let jloop () (when (< _row _sizeY)
                    (let/ec jcontinue
                (set! _geographicMapCellType (JR.send _geographicMapInterface jm_getCellTypeAt_1 (JR.send _basicGeographicMapCellPositionFactory jm_getAt_2 _column _row)))
                (set! _raceTrackGeographicMapCellType _geographicMapCellType)
                (set! _node (PathFindingNodeCost.jnew_3 (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)) (JR.send _basicGeographicMapCellPositionFactory jm_getAt_2 _column _row) (PathFindingNodeCostInfo.jnew_2 (JR.castIntegral 'LONG (JR.send _raceTrackGeographicMapCellType jm_getTravelCost_0)) (JR.castIntegral 'LONG (JR.i32 (- 1))))))
                (vector-set! (vector-ref (JR.get-field f_costArray this) _column) _row _node))
                    (set! _row (JR.i32 (+ _row 1))) (jloop))))))
                (set! _column (JR.i32 (+ _column 1))) (jloop))))))))
    (define/override (jm_searchTotalPath_3 _startPathFindingNodeList _endPathFindingNodeList _totalPaths)
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this "search" _e)
            (jreturn (JR.send (JR.get-field f_basicArrayListUtil this) jm_getImmutableInstance_0))))])
            (jreturn (JR.send this jm_search_2 (JR.send _startPathFindingNodeList jm_get_1 0) (JR.send _endPathFindingNodeList jm_get_1 0)))))))
    (define/override (jm_searchTotalPathN_4 _startPathFindingNodeList _endPathFindingNodeList _totalPaths _multipassState)
    (let ()
      (let/ec jreturn
        (if (= (JR.get-field f_step _multipassState) 0)
            (begin
            (JR.update! (JR.get-field f_step _multipassState) jold (JR.i32 (+ jold 1))))
            (if (= (JR.get-field f_step _multipassState) 1)
            (begin
            (JR.send this jm_searchStart_3 (JR.send _startPathFindingNodeList jm_get_1 0) (JR.send _endPathFindingNodeList jm_get_1 0) _multipassState))
            (when (= (JR.get-field f_step _multipassState) 2)
            (begin
            (jreturn (JR.send this jm_searchN_3 (JR.send _startPathFindingNodeList jm_get_1 0) (JR.send _endPathFindingNodeList jm_get_1 0) _multipassState))))))
        (jreturn (JR.send (JR.get-field f_basicArrayListUtil this) jm_getImmutableInstance_0)))))
    (define/public (jm_search_2 _startPathFindingNode _endPathFindingNode)
    (let ([_list JR.null][_pathList JR.null])
      (let/ec jreturn
        (set! _list (JR.send this jm_findPath_2 (JR.get-field f_geographicMapCellPosition _startPathFindingNode) (JR.get-field f_geographicMapCellPosition _endPathFindingNode)))
        (set! _pathList (BasicArrayListD.jnew_0))
        (JR.send _pathList jm_add_1 _list)
        (jreturn _pathList))))
    (define/public (jm_searchStart_3 _startPathFindingNode _endPathFindingNode _multipassState)
    (let ()
      (let/ec jreturn
        (JR.send this jm_findPathStart_3 (JR.get-field f_geographicMapCellPosition _startPathFindingNode) (JR.get-field f_geographicMapCellPosition _endPathFindingNode) _multipassState))))
    (define/public (jm_searchN_3 _startPathFindingNode _endPathFindingNode _multipassState)
    (let ([_list JR.null][_pathList JR.null])
      (let/ec jreturn
        (set! _list (JR.send this jm_findPathEnd_3 (JR.get-field f_geographicMapCellPosition _startPathFindingNode) (JR.get-field f_geographicMapCellPosition _endPathFindingNode) _multipassState))
        (when (JR.null? _list)
            (begin
            (jreturn (JR.send (JR.get-field f_basicArrayListUtil this) jm_getImmutableInstance_0))))
        (set! _pathList (BasicArrayListD.jnew_0))
        (JR.send _pathList jm_add_1 _list)
        (JR.set-field! f_iteration _multipassState 0)
        (JR.set-field! f_step _multipassState 0)
        (jreturn _pathList))))
    (define/public (jm_findPath_2 _start _target)
    (let ([_discoveryCalculation JR.null][_node JR.null][_targetColumn JR.null][_targetRow JR.null][_sizeX JR.null][_sizeY JR.null][_row JR.null][_column JR.null][_startNode JR.null][_geographicMapInterface JR.null][_basicGeographicMapCellPositionFactory JR.null][_allBinaryTiledLayer JR.null][_targetNode JR.null][_current JR.null][_neighbor JR.null][_neighborInfo JR.null][_calculatedCost JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_openPriorityQueue this) jm_clear_0)
        (JR.send (JR.get-field f_closedSet this) jm_clear_0)
        (set! _discoveryCalculation 0)
        (set! _node JR.null)
        (set! _targetColumn (JR.send _target jm_getColumn_0))
        (set! _targetRow (JR.send _target jm_getRow_0))
        (set! _sizeX (JR.length (JR.get-field f_costArray this)))
        (set! _sizeY (JR.length (vector-ref (JR.get-field f_costArray this) 0)))
        (begin
            (set! _column 0)
            (let/ec jbreak (let jloop () (when (< _column _sizeX)
                (let/ec jcontinue
            (begin
                (set! _row 0)
                (let/ec jbreak (let jloop () (when (< _row _sizeY)
                    (let/ec jcontinue
                (set! _discoveryCalculation (JR.i64 (+ (JR.castIntegral 'LONG (JR.send (JR.get-field f_mathUtil this) jm_abs_1 (JR.i32 (- _column _targetColumn)))) (JR.send (JR.get-field f_mathUtil this) jm_abs_1 (JR.i32 (- _row _targetRow))))))
                (set! _node (vector-ref (vector-ref (JR.get-field f_costArray this) _column) _row))
                (JR.set-field! f_totalCostP (JR.get-field f_pathFindingNodeCostInfoP _node) 0)
                (JR.set-field! f_costToEndP (JR.get-field f_pathFindingNodeCostInfoP _node) _discoveryCalculation))
                    (set! _row (JR.i32 (+ _row 1))) (jloop))))))
                (set! _column (JR.i32 (+ _column 1))) (jloop)))))
        (set! _startNode (vector-ref (vector-ref (JR.get-field f_costArray this) (JR.send _start jm_getColumn_0)) (JR.send _start jm_getRow_0)))
        (JR.send (JR.get-field f_openPriorityQueue this) jm_add_1 _startNode)
        (set! _geographicMapInterface (JR.get-field f_geographicMapInterface this))
        (set! _basicGeographicMapCellPositionFactory (JR.send _geographicMapInterface jm_getGeographicMapCellPositionFactory_0))
        (set! _allBinaryTiledLayer (JR.send _geographicMapInterface jm_getAllBinaryTiledLayer_0))
        (set! _targetNode (vector-ref (vector-ref (JR.get-field f_costArray this) (JR.send _target jm_getColumn_0)) (JR.send _target jm_getRow_0)))
        (set! _current JR.null)
        (let/ec jbreak (let jloop ()
                (let/ec jcontinue
            (set! _current (JR.send (JR.get-field f_openPriorityQueue this) jm_poll_0))
            (JR.send (JR.get-field f_closedSet this) jm_add_1 _current)
            (when (JR.send _current jm_equals_1 _targetNode)
                (begin
                (jreturn (JR.send this jm_extractPath_2 _start _current))))
            (set! _neighbor JR.null)
            (set! _neighborInfo JR.null)
            (set! _calculatedCost 0)
            (begin
                (set! _column (JR.i32 (- (JR.send (JR.get-field f_geographicMapCellPosition _current) jm_getColumn_0) 1)))
                (let/ec jbreak (let jloop () (when (< _column (JR.i32 (+ (JR.send (JR.get-field f_geographicMapCellPosition _current) jm_getColumn_0) 2)))
                    (let/ec jcontinue
                (begin
                    (set! _row (JR.i32 (- (JR.send (JR.get-field f_geographicMapCellPosition _current) jm_getRow_0) 1)))
                    (let/ec jbreak (let jloop () (when (< _row (JR.i32 (+ (JR.send (JR.get-field f_geographicMapCellPosition _current) jm_getRow_0) 2)))
                        (let/ec jcontinue
                    (when (and (and (and (and (> _column 0) (> _row 0)) (< _column (JR.send _allBinaryTiledLayer jm_getColumns_0))) (< _row (JR.send _allBinaryTiledLayer jm_getRows_0))) (JR.send _geographicMapInterface jm_isOnMap_1 (JR.send _basicGeographicMapCellPositionFactory jm_getAt_2 _column _row)))
                        (begin
                        (set! _neighbor (vector-ref (vector-ref (JR.get-field f_costArray this) _column) _row))
                        (when (JR.send (JR.get-field f_closedSet this) jm_contains_1 _neighbor)
                            (begin
                            (jcontinue (void))))
                        (set! _neighborInfo (JR.get-field f_pathFindingNodeCostInfoP _neighbor))
                        (set! _calculatedCost (JR.i64 (+ (JR.i64 (+ (JR.get-field f_costToEndP _neighborInfo) (JR.get-field f_costFromStartP _neighborInfo))) (JR.get-field f_totalCostP (JR.get-field f_pathFindingNodeCostInfoP _current)))))
                        (when (or (< _calculatedCost (JR.get-field f_totalCostP _neighborInfo)) (not (JR.send (JR.get-field f_openPriorityQueue this) jm_contains_1 _neighbor)))
                            (begin
                            (JR.set-field! f_totalCostP _neighborInfo _calculatedCost)
                            (JR.set-field! f_parent _neighbor _current)
                            (when (not (JR.send (JR.get-field f_openPriorityQueue this) jm_contains_1 _neighbor))
                                (begin
                                (when (JR.send _geographicMapInterface jm_isOfFourDirections_2 (JR.get-field f_geographicMapCellPosition _current) (JR.get-field f_geographicMapCellPosition _neighbor))
                                    (begin
                                    (JR.send (JR.get-field f_openPriorityQueue this) jm_add_1 _neighbor))))))))))
                        (set! _row (JR.i32 (+ _row 1))) (jloop))))))
                    (set! _column (JR.i32 (+ _column 1))) (jloop))))))
                (when (not (JR.send (JR.get-field f_openPriorityQueue this) jm_isEmpty_0)) (jloop))))
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_findPathStart_3 _start _target _multipassState)
    (let ([_discoveryCalculation JR.null][_node JR.null][_targetColumn JR.null][_targetRow JR.null][_sizeX JR.null][_sizeY JR.null][_row JR.null][_column JR.null][_startNode JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_openPriorityQueue this) jm_clear_0)
        (JR.send (JR.get-field f_closedSet this) jm_clear_0)
        (set! _discoveryCalculation 0)
        (set! _node JR.null)
        (set! _targetColumn (JR.send _target jm_getColumn_0))
        (set! _targetRow (JR.send _target jm_getRow_0))
        (set! _sizeX (JR.length (JR.get-field f_costArray this)))
        (set! _sizeY (JR.length (vector-ref (JR.get-field f_costArray this) 0)))
        (begin
            (set! _column 0)
            (let/ec jbreak (let jloop () (when (< _column _sizeX)
                (let/ec jcontinue
            (begin
                (set! _row 0)
                (let/ec jbreak (let jloop () (when (< _row _sizeY)
                    (let/ec jcontinue
                (set! _discoveryCalculation (JR.i64 (+ (JR.castIntegral 'LONG (JR.send (JR.get-field f_mathUtil this) jm_abs_1 (JR.i32 (- _column _targetColumn)))) (JR.send (JR.get-field f_mathUtil this) jm_abs_1 (JR.i32 (- _row _targetRow))))))
                (set! _node (vector-ref (vector-ref (JR.get-field f_costArray this) _column) _row))
                (JR.set-field! f_totalCostP (JR.get-field f_pathFindingNodeCostInfoP _node) 0)
                (JR.set-field! f_costToEndP (JR.get-field f_pathFindingNodeCostInfoP _node) _discoveryCalculation))
                    (set! _row (JR.i32 (+ _row 1))) (jloop))))))
                (set! _column (JR.i32 (+ _column 1))) (jloop)))))
        (set! _startNode (vector-ref (vector-ref (JR.get-field f_costArray this) (JR.send _start jm_getColumn_0)) (JR.send _start jm_getRow_0)))
        (JR.send (JR.get-field f_openPriorityQueue this) jm_add_1 _startNode)
        (JR.update! (JR.get-field f_step _multipassState) jold (JR.i32 (+ jold 1))))))
    (define/public (jm_findPathEnd_3 _start _target _multipassState)
    (let ([_geographicMapInterface JR.null][_basicGeographicMapCellPositionFactory JR.null][_allBinaryTiledLayer JR.null][_targetNode JR.null][_current JR.null][_total JR.null][_neighbor JR.null][_neighborInfo JR.null][_calculatedCost JR.null][_row JR.null][_column JR.null])
      (let/ec jreturn
        (set! _geographicMapInterface (JR.get-field f_geographicMapInterface this))
        (set! _basicGeographicMapCellPositionFactory (JR.send _geographicMapInterface jm_getGeographicMapCellPositionFactory_0))
        (set! _allBinaryTiledLayer (JR.send _geographicMapInterface jm_getAllBinaryTiledLayer_0))
        (set! _targetNode (vector-ref (vector-ref (JR.get-field f_costArray this) (JR.send _target jm_getColumn_0)) (JR.send _target jm_getRow_0)))
        (set! _current JR.null)
        (set! _total 0)
        (let/ec jbreak (let jloop ()
                (let/ec jcontinue
            (set! _current (JR.send (JR.get-field f_openPriorityQueue this) jm_poll_0))
            (JR.send (JR.get-field f_closedSet this) jm_add_1 _current)
            (when (JR.send _current jm_equals_1 _targetNode)
                (begin
                (jreturn (JR.send this jm_extractPath_2 _start _current))))
            (set! _neighbor JR.null)
            (set! _neighborInfo JR.null)
            (set! _calculatedCost 0)
            (begin
                (set! _column (JR.i32 (- (JR.send (JR.get-field f_geographicMapCellPosition _current) jm_getColumn_0) 1)))
                (let/ec jbreak (let jloop () (when (< _column (JR.i32 (+ (JR.send (JR.get-field f_geographicMapCellPosition _current) jm_getColumn_0) 2)))
                    (let/ec jcontinue
                (begin
                    (set! _row (JR.i32 (- (JR.send (JR.get-field f_geographicMapCellPosition _current) jm_getRow_0) 1)))
                    (let/ec jbreak (let jloop () (when (< _row (JR.i32 (+ (JR.send (JR.get-field f_geographicMapCellPosition _current) jm_getRow_0) 2)))
                        (let/ec jcontinue
                    (when (and (and (and (and (> _column 0) (> _row 0)) (< _column (JR.send _allBinaryTiledLayer jm_getColumns_0))) (< _row (JR.send _allBinaryTiledLayer jm_getRows_0))) (JR.send _geographicMapInterface jm_isOnMap_1 (JR.send _basicGeographicMapCellPositionFactory jm_getAt_2 _column _row)))
                        (begin
                        (set! _neighbor (vector-ref (vector-ref (JR.get-field f_costArray this) _column) _row))
                        (when (JR.send (JR.get-field f_closedSet this) jm_contains_1 _neighbor)
                            (begin
                            (jcontinue (void))))
                        (set! _neighborInfo (JR.get-field f_pathFindingNodeCostInfoP _neighbor))
                        (set! _calculatedCost (JR.i64 (+ (JR.i64 (+ (JR.get-field f_costToEndP _neighborInfo) (JR.get-field f_costFromStartP _neighborInfo))) (JR.get-field f_totalCostP (JR.get-field f_pathFindingNodeCostInfoP _current)))))
                        (when (or (< _calculatedCost (JR.get-field f_totalCostP _neighborInfo)) (not (JR.send (JR.get-field f_openPriorityQueue this) jm_contains_1 _neighbor)))
                            (begin
                            (JR.set-field! f_totalCostP _neighborInfo _calculatedCost)
                            (JR.set-field! f_parent _neighbor _current)
                            (when (not (JR.send (JR.get-field f_openPriorityQueue this) jm_contains_1 _neighbor))
                                (begin
                                (when (JR.send _geographicMapInterface jm_isOfFourDirections_2 (JR.get-field f_geographicMapCellPosition _current) (JR.get-field f_geographicMapCellPosition _neighbor))
                                    (begin
                                    (JR.send (JR.get-field f_openPriorityQueue this) jm_add_1 _neighbor))))))))))
                        (set! _row (JR.i32 (+ _row 1))) (jloop))))))
                    (set! _column (JR.i32 (+ _column 1))) (jloop)))))
            (set! _total (JR.i32 (+ _total 1)))
            (when (> _total 10)
                (begin
                (jreturn (JR.send (JR.get-field f_basicArrayListUtil this) jm_getImmutableInstance_0)))))
                (when (not (JR.send (JR.get-field f_openPriorityQueue this) jm_isEmpty_0)) (jloop))))
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_extractPath_2 _start _current)
    (let ([_path JR.null])
      (let/ec jreturn
        (set! _path (BasicArrayListD.jnew_0))
        (let/ec jbreak (let jloop () (when (not (eq? (JR.get-field f_parent _current) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
                (let/ec jcontinue
            (JR.send _path jm_add_1 (JR.get-field f_geographicMapCellPosition _current))
            (set! _current (JR.get-field f_parent _current))) (jloop))))
        (JR.send _path jm_add_1 _start)
        (JR.send (JR.get-field f_basicArrayListUtil this) jm_reverse_1 _path)
        (jreturn _path))))))
(define (PathFinder.jclassValue) PathFinder%)
(JR.registerType "PathFinder" PathFinder%)

(JR.registerClass! PathFinder% GeographicPathFinderBase% #f)

(define (PathFinder.jinit_0 this)
  (GeographicPathFinderBase.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_basicArrayListUtil this (BasicArrayListUtil.jm_getInstance_0))
    (set-field! f_mathUtil this (MathUtil.jm_getInstance_0))
    (set-field! f_openPriorityQueue this (ABPriorityQueue.jnew_0))
    (set-field! f_closedSet this (ABHashSet.jnew_0))
    (set-field! f_geographicMapInterface this (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
    (set-field! f_costArray this (PathFindingNodeCost.jstatic_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY))
  (void))
(define (PathFinder.jnew_0)
  (JR.clinitChain GeographicPathFinderBase%)
  (define this (new PathFinder% [jclass "PathFinder"]))
  (PathFinder.jinit_0 this)
  this)



