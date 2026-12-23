#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2003 AllBinary 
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
  "../../../../java/lang/Thread.rkt"
  "./WaypointPathRunnableBase.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./WaypointPathRunnableBase.rkt"))

(define WaypointPathRunnable%
  (class WaypointPathRunnableBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.WaypointPathRunnable")
    (field [f_logUtil JR.null])
    (define/override (jm_run_0)
    (let ([_waypointBehavior JR.null][_geographicMapCellPosition JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_RUN _commonStrings) _e)
            (JR.send this jm_setRunning_1 #f)))])
            (JR.send (JR.send (JR.get-field f_pathFindingLayer this) jm_getWaypointRunnableLogHelper_0) jm_start_1 (JR.get-field f_pathFindingLayer this))
            (set! _waypointBehavior (JR.send (JR.get-field f_pathFindingLayer this) jm_getWaypointBehavior_0))
            (set! _geographicMapCellPosition (JR.send (JR.get-field f_pathFindingLayer this) jm_getCurrentGeographicMapCellPosition_0))
            (when (JR.null? _geographicMapCellPosition)
                (begin
                (raise (JR.newException "Exception" "Should never be running here"))))
            (JR.send _waypointBehavior jm_setWaypointPathsList_1 (JR.send (JR.send (JR.send (JR.get-field f_targetPathFindingLayer this) jm_getWaypointBehavior_0) jm_getWaypoint_0) jm_getPathsListRunnable_1 _geographicMapCellPosition))
            (JR.send (JR.send (JR.get-field f_pathFindingLayer this) jm_getWaypointRunnableLogHelper_0) jm_end_1 (JR.get-field f_pathFindingLayer this))
            (Thread.jm_sleep_1 (JR.i64 (+ (JR.castIntegral 'LONG 15) (JR.i32 (* (JR.get-field f_priorityP this) 2)))))))))
    (define/override (jm_isDone_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))))
(define (WaypointPathRunnable.jclassValue) WaypointPathRunnable%)
(JR.registerType "WaypointPathRunnable" WaypointPathRunnable%)

(JR.registerClass! WaypointPathRunnable% WaypointPathRunnableBase% #f)

(define (WaypointPathRunnable.jinit_0 this)
  (WaypointPathRunnableBase.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (WaypointPathRunnable.jnew_0)
  (JR.clinitChain WaypointPathRunnableBase%)
  (define this (new WaypointPathRunnable% [jclass "WaypointPathRunnable"]))
  (WaypointPathRunnable.jinit_0 this)
  this)



