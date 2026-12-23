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
(provide (all-defined-out))
(provide (all-from-out "./BasePathFinderGraphVisitor.rkt"))

;1.4.2
(define PathFinderGraphHackVisitor%
  (class BasePathFinderGraphVisitor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.media.graphics.geography.map.racetrack.PathFinderGraphHackVisitor")
    (define/override (jm_visit_3 _graph _startPathFindingNodeList _endPathFindingNodeList)
    (let ()
      (let/ec jreturn
        (JR.send this jm_fixStart_2 _graph _startPathFindingNodeList)
        (JR.send this jm_fixEnd_2 _graph _endPathFindingNodeList)
        (JR.send this jm_fixOverPassEdges_1 _graph))))
    (define/public (jm_fixStart_2 _graph _startPathFindingNodeList)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_fixEnd_2 _graph _endPathFindingNodeList)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_fixOverPassEdges_1 _graph)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_fixPath_3 _startPathFindingNodeList _endPathFindingNodeList _pathList)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_removeOverPassEdges_1 _pathList)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_isValid_1 _graphPath)
    (let ()
      (let/ec jreturn
        (jreturn #f))))))
(define (PathFinderGraphHackVisitor.jclassValue) PathFinderGraphHackVisitor%)
(JR.registerType "PathFinderGraphHackVisitor" PathFinderGraphHackVisitor%)

(JR.registerClass! PathFinderGraphHackVisitor% BasePathFinderGraphVisitor% #f)

(define (PathFinderGraphHackVisitor.jinit_4 this _geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight)
  (BasePathFinderGraphVisitor.jinit_4 this _geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight)
    (let ()
      (let/ec jreturn
        (void))))
(define (PathFinderGraphHackVisitor.jnew_4 _geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight)
  (JR.clinitChain BasePathFinderGraphVisitor%)
  (define this (new PathFinderGraphHackVisitor% [jclass "PathFinderGraphHackVisitor"]))
  (PathFinderGraphHackVisitor.jinit_4 this _geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight)
  this)



