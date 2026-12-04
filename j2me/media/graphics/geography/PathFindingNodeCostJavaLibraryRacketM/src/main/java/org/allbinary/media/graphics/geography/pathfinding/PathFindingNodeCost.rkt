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
  "../../../../../../java/lang/Comparable.rkt"
  "./PathFindingNode.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./PathFindingNode.rkt"))

(define PathFindingNodeCost%
  (class PathFindingNode%
    (super-new)
    (field [f_commonSeps JR.null])
    (field [f_pathFindingNodeCostInfoP JR.null])
    (define/public (jm_getPathFindingNodeCostInfo_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_pathFindingNodeCostInfoP this)))))
    (define/public (jm_setPathFindingNodeCostInfo_1 _pathFindingNodeCostInfo)
    (let ()
      (let/ec jreturn
        (set-field! f_pathFindingNodeCostInfoP this _pathFindingNodeCostInfo))))
    (define/public (jm_compareTo_1 _pathFindingNodeCost)
    (let ()
      (let/ec jreturn
        (jreturn (send (get-field f_pathFindingNodeCostInfoP this) jm_compareTo_1 (get-field f_pathFindingNodeCostInfoP _pathFindingNodeCost))))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null][_pathFindingNode JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (send _stringBuffer jm_append_1 (JR.className this))
        (send _stringBuffer jm_append_1 (get-field f_COLON_SEP (CommonLabels.jm_getInstance_0)))
        (send _stringBuffer jm_append_1 (send (send this jm_getPathFindingNodeCostInfo_0) jm_toString_0))
        (send _stringBuffer jm_append_1 " Path: ")
        (send _stringBuffer jm_append_1 (JR.toString (get-field f_geographicMapCellPosition this)))
        (set! _pathFindingNode (get-field f_parent this))
        (let/ec jbreak (let jloop () (when (not (JR.null? _pathFindingNode))
                (let/ec jcontinue
            (send _stringBuffer jm_append_1 (JR.toString (get-field f_geographicMapCellPosition _pathFindingNode)))
            (send _stringBuffer jm_append_1 (get-field f_SPACE (get-field f_commonSeps this)))
            (set! _pathFindingNode (get-field f_parent _pathFindingNode))) (jloop))))
        (jreturn (send _stringBuffer jm_toString_0)))))))
(define (PathFindingNodeCost.jclassValue) PathFindingNodeCost%)

(JR.registerClass! PathFindingNodeCost% PathFindingNode% #f)

(define PathFindingNodeCost.jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY 'jnone)
(define (PathFindingNodeCost.jstatic_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY)
  (JR.clinitChain PathFindingNode%)
  (when (eq? PathFindingNodeCost.jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY 'jnone) (set! PathFindingNodeCost.jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY (JR.newArray JR.null 0 0)))
  PathFindingNodeCost.jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY)
(define (PathFindingNodeCost.jsetstatic_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY value)
  (JR.clinitChain PathFindingNode%) (set! PathFindingNodeCost.jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY value))

(define (PathFindingNodeCost.jinit_3 this _parent _geographicMapCellPosition _pathFindingNodeCostInfo)
  (PathFindingNode.jinit_2 this _parent _geographicMapCellPosition)
    (set-field! f_commonSeps this (CommonSeps.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void)
        (set-field! f_pathFindingNodeCostInfoP this _pathFindingNodeCostInfo)
        (when (JR.null? (get-field f_geographicMapCellPosition this))
            (begin
            (raise (JR.newException "Exception" "No GeographicMapCellPosition"))))
        (when (JR.null? (send this jm_getPathFindingNodeCostInfo_0))
            (begin
            (raise (JR.newException "Exception" "No PathFindingNodeCostInfo")))))))
(define (PathFindingNodeCost.jnew_3 _parent _geographicMapCellPosition _pathFindingNodeCostInfo)
  (JR.clinitChain PathFindingNode%)
  (define this (new PathFindingNodeCost% [jclass "PathFindingNodeCost"]))
  (PathFindingNodeCost.jinit_3 this _parent _geographicMapCellPosition _pathFindingNodeCostInfo)
  this)



