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
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define PathFindingNodeCostInfoFactoryBaseInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBaseInterface")
    (define/public (jm_create_5 _geographicMapInterface _comingFromGeographicMapCellPosition _geographicMapCellPosition _costFromStart _costToEnd)
      (raise (JR.newException "AbstractMethodError" "create")))
    (define/public (jm_getTotalCost_3 _geographicMapInterface _comingFromGeographicMapCellPosition _geographicMapCellPosition)
      (raise (JR.newException "AbstractMethodError" "getTotalCost")))))
(define (PathFindingNodeCostInfoFactoryBaseInterface.jclassValue) PathFindingNodeCostInfoFactoryBaseInterface%)
(JR.registerType "PathFindingNodeCostInfoFactoryBaseInterface" PathFindingNodeCostInfoFactoryBaseInterface%)

(define (PathFindingNodeCostInfoFactoryBaseInterface.jinit_0 this)
  (void))
(define (PathFindingNodeCostInfoFactoryBaseInterface.jnew_0)
  (define this (new PathFindingNodeCostInfoFactoryBaseInterface% [jclass "PathFindingNodeCostInfoFactoryBaseInterface"]))
  (PathFindingNodeCostInfoFactoryBaseInterface.jinit_0 this)
  this)



