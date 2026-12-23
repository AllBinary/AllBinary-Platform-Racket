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
  "../../../../../../java/lang/Comparable.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["./PathFindingNodeCostInfoData.rkt" (PathFindingNodeCostInfoData.jm_getInstance_0)])
(provide (all-defined-out))

(define PathFindingNodeCostInfo%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfo")
    (field [f_pathFindingNodeCostInfoData JR.null])
    (field [f_costFromStartP 0])
    (field [f_costToEndP 0])
    (field [f_totalCostP 0])
    (define/public (jm_setCostToEnd_1 _costToEnd)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_costToEndP this _costToEnd))))
    (define/public (jm_setTotalCost_1 _totalCost)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_totalCostP this _totalCost))))
    (define/public (jm_setCalculatedTotalCost_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_totalCostP this (JR.i64 (+ (JR.get-field f_costFromStartP this) (JR.get-field f_costToEndP this))))
        (when (> (JR.get-field f_totalCostP this) (JR.get-field f_MAX_NODE_COST (JR.get-field f_pathFindingNodeCostInfoData this)))
            (begin
            (raise (JR.newException "Exception" "Max Cost Exceeded")))))))
    (define/public (jm_setCostFromStart_1 _cost)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_costFromStartP this _cost))))
    (define/public (jm_addCostFromStart_1 _cost)
    (let ()
      (let/ec jreturn
        (JR.update! (JR.get-field f_costFromStartP this) jold (JR.i64 (+ jold _cost))))))
    (define/public (jm_compareTo_1 _pathFindingNodeCostInfo)
    (let ()
      (let/ec jreturn
        (if (< (JR.get-field f_totalCostP this) (JR.get-field f_totalCostP _pathFindingNodeCostInfo))
            (begin
            (jreturn (JR.i32 (- 1))))
            (when (> (JR.get-field f_totalCostP this) (JR.get-field f_totalCostP _pathFindingNodeCostInfo))
            (begin
            (jreturn 1))))
        (jreturn 0))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.javaClass this))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_COLON_SEP (CommonLabels.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 "CostFromStart: ")
        (JR.send _stringBuffer jm_appendlong_1 (JR.get-field f_costFromStartP this))
        (JR.send _stringBuffer jm_append_1 " CostToEnd: ")
        (JR.send _stringBuffer jm_appendlong_1 (JR.get-field f_costToEndP this))
        (JR.send _stringBuffer jm_append_1 " TotalCost: ")
        (JR.send _stringBuffer jm_appendlong_1 (JR.get-field f_totalCostP this))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (PathFindingNodeCostInfo.jclassValue) PathFindingNodeCostInfo%)
(JR.registerType "PathFindingNodeCostInfo" PathFindingNodeCostInfo%)

(define (PathFindingNodeCostInfo.jinit_2 this _costFromStart _costToGoal)
    (set-field! f_pathFindingNodeCostInfoData this (PathFindingNodeCostInfoData.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_costFromStartP this _costFromStart)
        (JR.set-field! f_costToEndP this _costToGoal)
        (JR.send this jm_setCalculatedTotalCost_0))))
(define (PathFindingNodeCostInfo.jnew_2 _costFromStart _costToGoal)
  (define this (new PathFindingNodeCostInfo% [jclass "PathFindingNodeCostInfo"]))
  (PathFindingNodeCostInfo.jinit_2 this _costFromStart _costToGoal)
  this)



