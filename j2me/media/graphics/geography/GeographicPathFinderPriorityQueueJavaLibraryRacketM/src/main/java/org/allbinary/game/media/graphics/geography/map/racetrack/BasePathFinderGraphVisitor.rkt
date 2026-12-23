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
(lazy-require ["../../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFinderGraphVisitorBase.rkt"))

;1.4.2
(define BasePathFinderGraphVisitor%
  (class PathFinderGraphVisitorBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.media.graphics.geography.map.racetrack.BasePathFinderGraphVisitor")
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
        (set! _startPathFindingNode JR.null)
        (begin
            (set! _index (JR.i32 (- (JR.send _startPathFindingNodeList jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _startPathFindingNode (JR.send _startPathFindingNodeList jm_get_1 _index))
            (JR.send _pathList jm_remove_1 (JR.get-field f_geographicMapCellPosition _startPathFindingNode))
            (JR.send _pathList jm_addAt_2 0 (JR.get-field f_geographicMapCellPosition _startPathFindingNode)))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))
    (define/override (jm_isValid_1 _graphPath)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/override (jm_getInvalidReason_1 _graphPath)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))))))
(define (BasePathFinderGraphVisitor.jclassValue) BasePathFinderGraphVisitor%)
(JR.registerType "BasePathFinderGraphVisitor" BasePathFinderGraphVisitor%)

(JR.registerClass! BasePathFinderGraphVisitor% PathFinderGraphVisitorBase% #f)

(define (BasePathFinderGraphVisitor.jinit_4 this _geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight)
  (PathFinderGraphVisitorBase.jinit_0 this)
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_geographicMapInterface this _geographicMapInterface)
        (JR.set-field! f_edgeMinimum this _edgeMinimum)
        (JR.set-field! f_minPathWeight this _minPathWeight)
        (JR.set-field! f_maxPathWeight this _maxPathWeight))))
(define (BasePathFinderGraphVisitor.jnew_4 _geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight)
  (JR.clinitChain PathFinderGraphVisitorBase%)
  (define this (new BasePathFinderGraphVisitor% [jclass "BasePathFinderGraphVisitor"]))
  (BasePathFinderGraphVisitor.jinit_4 this _geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight)
  this)



