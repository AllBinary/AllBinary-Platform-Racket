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
  "../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFinderGraphVisitorBase.rkt")
(lazy-require ["../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFinderGraphVisitorBase.rkt"))

(define BasePathFinderGraphVisitor%
  (class PathFinderGraphVisitorBase%
    (super-new)
    (field [f_geographicMapInterface JR.null])
    (field [f_edgeMinimum 0])
    (field [f_minPathWeight 0])
    (field [f_maxPathWeight 0])
    (define/override (jm_visit_3 _graph _startPathFindingNodeList _endPathFindingNodeList)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_fixPath_3 _startPathFindingNodeList _endPathFindingNodeList _pathList)
    (let ([_startPathFindingNode JR.null][_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.i32 (- (send _startPathFindingNodeList jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _startPathFindingNode (send _startPathFindingNodeList jm_get_1 _index))
            (send _pathList jm_remove_1 (get-field f_geographicMapCellPosition _startPathFindingNode))
            (send _pathList jm_addAt_2 0 (get-field f_geographicMapCellPosition _startPathFindingNode)))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))
    (define/override (jm_isValid_1 _graphPath)
    (let ()
      (let/ec jreturn
        (if (and (and (> (JR.className (send _graphPath jm_getEdgeList_0)) (get-field f_edgeMinimum this)) (< (send _graphPath jm_getWeight_0) (get-field f_maxPathWeight this))) (> (send _graphPath jm_getWeight_0) (get-field f_minPathWeight this)))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/override (jm_getInvalidReason_1 _graphPath)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (when (< (JR.className (send _graphPath jm_getEdgeList_0)) (get-field f_edgeMinimum this))
            (begin
            (send _stringBuffer jm_append_1 (JR.concat "Ignoring Small: " (JR.str (JR.className (send _graphPath jm_getEdgeList_0)))))))
        (when (<= (send _graphPath jm_getWeight_0) (get-field f_minPathWeight this))
            (begin
            (send _stringBuffer jm_append_1 (JR.concat " Low Weighted Path: " (JR.str (send _graphPath jm_getWeight_0))))))
        (when (>= (send _graphPath jm_getWeight_0) (get-field f_maxPathWeight this))
            (begin
            (send _stringBuffer jm_append_1 (JR.concat " To High Weighted Path: " (JR.str (send _graphPath jm_getWeight_0))))))
        (jreturn (send _stringBuffer jm_toString_0)))))))
(define (BasePathFinderGraphVisitor.jclassValue) BasePathFinderGraphVisitor%)

(JR.registerClass! BasePathFinderGraphVisitor% PathFinderGraphVisitorBase% #f)

(define (BasePathFinderGraphVisitor.jinit_4 this _geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight)
  (PathFinderGraphVisitorBase.jinit_0 this)
    
    
    
    
    (let ()
      (let/ec jreturn
        (set-field! f_geographicMapInterface this _geographicMapInterface)
        (set-field! f_edgeMinimum this _edgeMinimum)
        (set-field! f_minPathWeight this _minPathWeight)
        (set-field! f_maxPathWeight this _maxPathWeight))))
(define (BasePathFinderGraphVisitor.jnew_4 _geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight)
  (JR.clinitChain PathFinderGraphVisitorBase%)
  (define this (new BasePathFinderGraphVisitor% [jclass "BasePathFinderGraphVisitor"]))
  (BasePathFinderGraphVisitor.jinit_4 this _geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight)
  this)



