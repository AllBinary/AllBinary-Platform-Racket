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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/thread/PriorityRunnable.rkt"
  "../../../../org/allbinary/thread/RunnableInterface.rkt"
  "../../../../java/lang/Integer.rkt"
  "../../../../java/lang/Thread.rkt")
(lazy-require ["../../../../org/allbinary/math/LayerDistanceUtil.rkt" (LayerDistanceUtil.jm_getInstance_0)])
(lazy-require ["./NullPathFindingLayer.rkt" (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/thread/RunnableInterface.rkt"))
(provide (all-from-out "../../../../org/allbinary/thread/PriorityRunnable.rkt"))

(define WaypointPathRunnableBase%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.WaypointPathRunnableBase")
    (field [f_layerDistanceUtil JR.null])
    (field [f_pathFindingLayer JR.null])
    (field [f_targetPathFindingLayer JR.null])
    (field [f_priorityP 0])
    (field [f_runningP #f])
    (define/public (jm_isRunning_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_runningP this)))))
    (define/public (jm_setRunning_1 _isRunning)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_runningP this _isRunning))))
    (define/public (jm_setThread_1 _thread)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setTargetLayer_1 _waypointLayer)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_targetPathFindingLayer this _waypointLayer)
        (JR.send this jm_setPriority_0))))
    (define/public (jm_setPriority_0)
    (let ([_pathFindingLayer JR.null][_targetLayer JR.null][_distance JR.null][_distanceCategory JR.null])
      (let/ec jreturn
        (set! _pathFindingLayer (JR.get-field f_pathFindingLayer this))
        (set! _targetLayer (JR.get-field f_targetPathFindingLayer this))
        (when (not (JR.null? _targetLayer))
            (begin
            (set! _distance (JR.send (JR.get-field f_layerDistanceUtil this) jm_getDistance_2 _targetLayer _pathFindingLayer))
            (set! _distanceCategory (JR.idiv _distance 70))
            (JR.set-field! f_priorityP this _distanceCategory))))))
    (define/public (jm_getTargetLayer_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_targetPathFindingLayer this)))))
    (define/public (jm_setUnitLayer_1 _unitLayer)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_pathFindingLayer this _unitLayer))))
    (define/public (jm_getPriority_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_priorityP this)))))
    (define/public (jm_isDone_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/public (jm_run_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn (void))))))
(define (WaypointPathRunnableBase.jclassValue) WaypointPathRunnableBase%)
(JR.registerType "WaypointPathRunnableBase" WaypointPathRunnableBase%)

(define (WaypointPathRunnableBase.jinit_0 this)
    (set-field! f_layerDistanceUtil this (LayerDistanceUtil.jm_getInstance_0))
    (set-field! f_pathFindingLayer this (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER))
    (set-field! f_targetPathFindingLayer this (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER))
    (set-field! f_priorityP this (Integer.jstatic_MAX_VALUE))
    
  (void))
(define (WaypointPathRunnableBase.jnew_0)
  (define this (new WaypointPathRunnableBase% [jclass "WaypointPathRunnableBase"]))
  (WaypointPathRunnableBase.jinit_0 this)
  this)



