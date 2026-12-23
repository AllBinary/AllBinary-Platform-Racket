#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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

(define PathFindingNodeCostInfoFactoryBase%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBase")
    (define/public (jm_create_5 _geographicMapInterface _comingFromGeographicMapCellPosition _geographicMapCellPosition _costFromStart _costToEnd)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getTotalCost_3 _geographicMapInterface _comingFromGeographicMapCellPosition _geographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (PathFindingNodeCostInfoFactoryBase.jclassValue) PathFindingNodeCostInfoFactoryBase%)
(JR.registerType "PathFindingNodeCostInfoFactoryBase" PathFindingNodeCostInfoFactoryBase%)

(define PathFindingNodeCostInfoFactoryBase.jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE 'jnone)
(define (PathFindingNodeCostInfoFactoryBase.jstatic_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE)
  (when (eq? PathFindingNodeCostInfoFactoryBase.jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE 'jnone) (set! PathFindingNodeCostInfoFactoryBase.jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE (PathFindingNodeCostInfoFactoryBase.jnew_0)))
  PathFindingNodeCostInfoFactoryBase.jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE)
(define (PathFindingNodeCostInfoFactoryBase.jsetstatic_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE value) (set! PathFindingNodeCostInfoFactoryBase.jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE value))

(define (PathFindingNodeCostInfoFactoryBase.jinit_0 this)
  (void))
(define (PathFindingNodeCostInfoFactoryBase.jnew_0)
  (define this (new PathFindingNodeCostInfoFactoryBase% [jclass "PathFindingNodeCostInfoFactoryBase"]))
  (PathFindingNodeCostInfoFactoryBase.jinit_0 this)
  this)



