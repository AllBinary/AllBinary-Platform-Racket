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
  "./PathFindingInfoInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListUtil.rkt" (BasicArrayListUtil.jm_getInstance_0)])
(lazy-require ["./PathFindingNodeCostInfoFactoryBase.rkt" (PathFindingNodeCostInfoFactoryBase.jstatic_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE)])
(lazy-require ["./GeographicPathFinderBase.rkt" (GeographicPathFinderBase.jstatic_NULL_GEOGRAPHIC_PATH_FINDER_BASE)])
(provide (all-defined-out))
(provide (all-from-out "./PathFindingInfoInterface.rkt"))

(define PathFindingInfo%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo")
    (field [f_pathFinder JR.null])
    (field [f_startPathFindingNodeList JR.null])
    (field [f_endPathFindingNodeList JR.null])
    (field [f_pathFindingNodeCostInfoFactoryInterface JR.null])
    (define/public (jm_getStartPathFindingNodeList_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_startPathFindingNodeList this)))))
    (define/public (jm_getEndPathFindingNodeList_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_endPathFindingNodeList this)))))
    (define/public (jm_getPathFinder_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_pathFinder this)))))
    (define/public (jm_addStartPathFindingNode_1 _startPathFindingNode)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_startPathFindingNodeList this) jm_add_1 _startPathFindingNode))))
    (define/public (jm_addEndPathFindingNode_1 _endPathFindingNode)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_endPathFindingNodeList this) jm_add_1 _endPathFindingNode))))
    (define/public (jm_setPathFinder_1 _pathFinder)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_pathFinder this _pathFinder))))
    (define/public (jm_getPathFindingNodeCostInfoFactoryInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_pathFindingNodeCostInfoFactoryInterface this)))))))
(define (PathFindingInfo.jclassValue) PathFindingInfo%)
(JR.registerType "PathFindingInfo" PathFindingInfo%)

(define PathFindingInfo.jcell_NULL_PATH_FINDING_INFO 'jnone)
(define (PathFindingInfo.jstatic_NULL_PATH_FINDING_INFO)
  (when (eq? PathFindingInfo.jcell_NULL_PATH_FINDING_INFO 'jnone) (set! PathFindingInfo.jcell_NULL_PATH_FINDING_INFO (PathFindingInfo.jnew_3 (PathFindingNodeCostInfoFactoryBase.jstatic_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE) (JR.send (BasicArrayListUtil.jm_getInstance_0) jm_getImmutableInstance_0) (JR.send (BasicArrayListUtil.jm_getInstance_0) jm_getImmutableInstance_0))))
  PathFindingInfo.jcell_NULL_PATH_FINDING_INFO)
(define (PathFindingInfo.jsetstatic_NULL_PATH_FINDING_INFO value) (set! PathFindingInfo.jcell_NULL_PATH_FINDING_INFO value))

(define (PathFindingInfo.jinit_3 this _pathFindingNodeCostInfoFactoryInterface _startPathFindingNodeList _endPathFindingNodeList)
    (set-field! f_pathFinder this (GeographicPathFinderBase.jstatic_NULL_GEOGRAPHIC_PATH_FINDER_BASE))
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_pathFindingNodeCostInfoFactoryInterface this _pathFindingNodeCostInfoFactoryInterface)
        (JR.set-field! f_startPathFindingNodeList this _startPathFindingNodeList)
        (JR.set-field! f_endPathFindingNodeList this _endPathFindingNodeList))))
(define (PathFindingInfo.jnew_3 _pathFindingNodeCostInfoFactoryInterface _startPathFindingNodeList _endPathFindingNodeList)
  (define this (new PathFindingInfo% [jclass "PathFindingInfo"]))
  (PathFindingInfo.jinit_3 this _pathFindingNodeCostInfoFactoryInterface _startPathFindingNodeList _endPathFindingNodeList)
  this)



