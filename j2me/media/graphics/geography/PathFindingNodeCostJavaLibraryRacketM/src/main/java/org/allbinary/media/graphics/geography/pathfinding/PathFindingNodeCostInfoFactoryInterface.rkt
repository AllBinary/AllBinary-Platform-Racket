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
  "./PathFindingNodeCostInfoFactoryBaseInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./PathFindingNodeCostInfoFactoryBaseInterface.rkt"))

(define PathFindingNodeCostInfoFactoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryInterface")
    (define/public (jm_getInstance_4 _comingFromGeographicMapCellPosition _geographicMapCellPosition _costFromStart _costToEnd)
      (raise (JR.newException "AbstractMethodError" "getInstance")))
    (define/public (jm_getInstance_2 _comingFromGeographicMapCellPosition _geographicMapCellPosition)
      (raise (JR.newException "AbstractMethodError" "getInstance")))
    (define/public (jm_getTotalCost_2 _comingFromGeographicMapCellPosition _geographicMapCellPosition)
      (raise (JR.newException "AbstractMethodError" "getTotalCost")))))
(define (PathFindingNodeCostInfoFactoryInterface.jclassValue) PathFindingNodeCostInfoFactoryInterface%)
(JR.registerType "PathFindingNodeCostInfoFactoryInterface" PathFindingNodeCostInfoFactoryInterface%)

(define (PathFindingNodeCostInfoFactoryInterface.jinit_0 this)
  (void))
(define (PathFindingNodeCostInfoFactoryInterface.jnew_0)
  (define this (new PathFindingNodeCostInfoFactoryInterface% [jclass "PathFindingNodeCostInfoFactoryInterface"]))
  (PathFindingNodeCostInfoFactoryInterface.jinit_0 this)
  this)



