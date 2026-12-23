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
(lazy-require ["./PathFindingNodeCostInfo.rkt" (PathFindingNodeCostInfo.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "./PathFindingNodeCostInfoFactoryBase.rkt"))

(define PathFindingNodeCostInfoFactory%
  (class PathFindingNodeCostInfoFactoryBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactory")
    (field [f_pathFindingNodeCostInfoAdjacencyList JR.null])
    (define/override (jm_create_5 _geographicMapInterface _goingToGeographicMapCellPosition _geographicMapCellPosition _costFromStart _costToEnd)
    (let ()
      (let/ec jreturn
        (JR.send this jm_getInstance_4 _goingToGeographicMapCellPosition _geographicMapCellPosition _costFromStart _costToEnd))))
    (define/public (jm_getInstance_4 _goingToGeographicMapCellPosition _geographicMapCellPosition _costFromStart _costToEnd)
    (let ([_pathFindingNodeCostInfo JR.null])
      (let/ec jreturn
        (set! _pathFindingNodeCostInfo (JR.send this jm_getInstance_2 _goingToGeographicMapCellPosition _geographicMapCellPosition))
        (if (JR.null? _pathFindingNodeCostInfo)
            (begin
            (set! _pathFindingNodeCostInfo (PathFindingNodeCostInfo.jnew_2 _costFromStart _costToEnd))
            (JR.send _pathFindingNodeCostInfo jm_setCalculatedTotalCost_0)
            (vector-set! (vector-ref (JR.get-field f_pathFindingNodeCostInfoAdjacencyList this) (JR.send _geographicMapCellPosition jm_getId_0)) (JR.send _goingToGeographicMapCellPosition jm_getId_0) _pathFindingNodeCostInfo))
            (begin
            (JR.send _pathFindingNodeCostInfo jm_setCostFromStart_1 _costFromStart)
            (JR.send _pathFindingNodeCostInfo jm_setCostToEnd_1 _costToEnd)
            (JR.send _pathFindingNodeCostInfo jm_setCalculatedTotalCost_0)))
        (jreturn _pathFindingNodeCostInfo))))
    (define/public (jm_getInstance_2 _goingToFromGeographicMapCellPosition _geographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (jreturn (vector-ref (vector-ref (JR.get-field f_pathFindingNodeCostInfoAdjacencyList this) (JR.send _geographicMapCellPosition jm_getId_0)) (JR.send _goingToFromGeographicMapCellPosition jm_getId_0))))))
    (define/override (jm_getTotalCost_3 _geographicMapInterface _comingFromGeographicMapCellPosition _geographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_totalCostP (JR.send this jm_getInstance_2 _comingFromGeographicMapCellPosition _geographicMapCellPosition))))))))
(define (PathFindingNodeCostInfoFactory.jclassValue) PathFindingNodeCostInfoFactory%)
(JR.registerType "PathFindingNodeCostInfoFactory" PathFindingNodeCostInfoFactory%)

(JR.registerClass! PathFindingNodeCostInfoFactory% PathFindingNodeCostInfoFactoryBase% #f)

(define (PathFindingNodeCostInfoFactory.jinit_1 this _max)
  (PathFindingNodeCostInfoFactoryBase.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_pathFindingNodeCostInfoAdjacencyList this (JR.newArray JR.null _max _max)))))
(define (PathFindingNodeCostInfoFactory.jnew_1 _max)
  (JR.clinitChain PathFindingNodeCostInfoFactoryBase%)
  (define this (new PathFindingNodeCostInfoFactory% [jclass "PathFindingNodeCostInfoFactory"]))
  (PathFindingNodeCostInfoFactory.jinit_1 this _max)
  this)



