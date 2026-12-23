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
  "../../../../../../java/lang/Integer.rkt")
(provide (all-defined-out))

(define PathFindingNodeCostInfoData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoData")
    (field [f_MAX_TOTAL_COST 0])
    (field [f_MAX_NODE_COST 0])))
(define (PathFindingNodeCostInfoData.jclassValue) PathFindingNodeCostInfoData%)
(JR.registerType "PathFindingNodeCostInfoData" PathFindingNodeCostInfoData%)

(define PathFindingNodeCostInfoData.jcell_instance 'jnone)
(define (PathFindingNodeCostInfoData.jstatic_instance)
  (when (eq? PathFindingNodeCostInfoData.jcell_instance 'jnone) (set! PathFindingNodeCostInfoData.jcell_instance (PathFindingNodeCostInfoData.jnew_0)))
  PathFindingNodeCostInfoData.jcell_instance)
(define (PathFindingNodeCostInfoData.jsetstatic_instance value) (set! PathFindingNodeCostInfoData.jcell_instance value))

(define (PathFindingNodeCostInfoData.jinit_0 this)
    (set-field! f_MAX_TOTAL_COST this (Integer.jstatic_MAX_VALUE))
    (set-field! f_MAX_NODE_COST this (JR.idiv (Integer.jstatic_MAX_VALUE) 10000))
    (let ()
      (let/ec jreturn (void))))
(define (PathFindingNodeCostInfoData.jnew_0)
  (define this (new PathFindingNodeCostInfoData% [jclass "PathFindingNodeCostInfoData"]))
  (PathFindingNodeCostInfoData.jinit_0 this)
  this)

(define (PathFindingNodeCostInfoData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (PathFindingNodeCostInfoData.jstatic_instance)))))



