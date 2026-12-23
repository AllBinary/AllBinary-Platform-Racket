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
  "../../../../org/allbinary/thread/ARunnable.rkt"
  "../../../../java/lang/Runnable.rkt"
  "./WaypointPathRunnableBase.rkt")
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/graphics/geography/pathfinding/MultipassState.rkt" (MultipassState.jnew_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListUtil.rkt" (BasicArrayListUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./WaypointPathRunnableBase.rkt"))

(define MultipassWaypointPathRunnable%
  (class WaypointPathRunnableBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.MultipassWaypointPathRunnable")
    (field [f_logUtil JR.null])
    (field [f_basicArrayListUtil JR.null])
    (field [f_multipassState JR.null])
    (field [f_done #f])
    (field [f_list JR.null])
    (field [f_pathFindingInfo JR.null])
    (field [f_FIRST_RUNNABLE JR.null])
    (field [f_SECOND_RUNNABLE JR.null])
    (field [f_END_RUNNABLE JR.null])
    (field [f_ALREADY_ENDED_RUNNABLE JR.null])
    (field [f_currentPassRunnable JR.null])
    (define/override (jm_setRunning_1 _isRunning)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_runningP this _isRunning)
        (when (JR.get-field f_runningP this)
            (begin
            (JR.send this jm_reset_0)
            (JR.set-field! f_done this #f))))))
    (define/override (jm_run_0)
    (let ([_logUtil JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_RUN _commonStrings) _e)
            (JR.send this jm_setRunning_1 #f)))])
            (JR.send (JR.get-field f_currentPassRunnable this) jm_run_0)))))
    (define/public (jm_reset2_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_step (JR.get-field f_multipassState this) 0)
        (JR.set-field! f_iteration (JR.get-field f_multipassState this) 0)
        (JR.set-field! f_iteration2 (JR.get-field f_multipassState this) 0)
        (JR.set-field! f_pathFindingInfo this (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))))
    (define/public (jm_finish_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_reset2_0)
        (JR.set-field! f_currentPassRunnable this (JR.get-field f_ALREADY_ENDED_RUNNABLE this))
        (JR.set-field! f_done this #t))))
    (define/override (jm_isDone_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_done this)))))
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_reset2_0)
        (JR.set-field! f_currentPassRunnable this (JR.get-field f_FIRST_RUNNABLE this))
        (JR.set-field! f_done this #f))))
    (define/public (jm_processFirstRunnable_0)
    (let ([_geographicMapCellPosition JR.null][_localPathFindingInfo JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_RUN _commonStrings) _e)
            (JR.send this jm_setRunning_1 #f)
            (JR.send this jm_finish_0)))])
            (JR.send (JR.send (JR.get-field f_pathFindingLayer this) jm_getWaypointRunnableLogHelper_0) jm_start_1 (JR.get-field f_pathFindingLayer this))
            (JR.send this jm_reset2_0)
            (set! _geographicMapCellPosition (JR.send (JR.get-field f_pathFindingLayer this) jm_getCurrentGeographicMapCellPosition_0))
            (when (JR.null? _geographicMapCellPosition)
                (begin
                (raise (JR.newException "Exception" "Should never be running here"))))
            (JR.set-field! f_pathFindingInfo this (JR.send (JR.send (JR.send (JR.get-field f_targetPathFindingLayer this) jm_getWaypointBehavior_0) jm_getWaypoint_0) jm_getPathFindingInfo_1 _geographicMapCellPosition))
            (set! _localPathFindingInfo (JR.get-field f_pathFindingInfo this))
            (JR.set-field! f_list this (JR.send (JR.send (JR.send (JR.get-field f_targetPathFindingLayer this) jm_getWaypointBehavior_0) jm_getWaypoint_0) jm_getPathsList_3 _geographicMapCellPosition _localPathFindingInfo (JR.get-field f_multipassState this)))
            (if (not (eq? (JR.get-field f_list this) (JR.send (JR.get-field f_basicArrayListUtil this) jm_getImmutableInstance_0)))
                (begin
                (JR.send (JR.get-field f_END_RUNNABLE this) jm_run_0))
                (begin
                (JR.set-field! f_currentPassRunnable this (JR.get-field f_SECOND_RUNNABLE this))))))))
    (define/public (jm_processSecondRunnable_0)
    (let ([_geographicMapCellPosition JR.null][_localPathFindingInfo JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_RUN _commonStrings) _e)
            (JR.send this jm_setRunning_1 #f)
            (JR.send this jm_finish_0)))])
            (set! _geographicMapCellPosition (JR.send (JR.get-field f_pathFindingLayer this) jm_getCurrentGeographicMapCellPosition_0))
            (set! _localPathFindingInfo (JR.get-field f_pathFindingInfo this))
            (JR.set-field! f_list this (JR.send (JR.send (JR.send (JR.get-field f_targetPathFindingLayer this) jm_getWaypointBehavior_0) jm_getWaypoint_0) jm_getPathsList_3 _geographicMapCellPosition _localPathFindingInfo (JR.get-field f_multipassState this)))
            (when (not (eq? (JR.get-field f_list this) (JR.send (JR.get-field f_basicArrayListUtil this) jm_getImmutableInstance_0)))
                (begin
                (JR.send (JR.get-field f_END_RUNNABLE this) jm_run_0)))))))
    (define/public (jm_processEndRunnable_0)
    (let ([_waypointBehavior JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_RUN _commonStrings) _e)
            (JR.send this jm_setRunning_1 #f)))])
            (set! _waypointBehavior (JR.send (JR.get-field f_pathFindingLayer this) jm_getWaypointBehavior_0))
            (JR.send _waypointBehavior jm_setWaypointPathsList_1 (JR.get-field f_list this))
            (JR.send (JR.send (JR.get-field f_pathFindingLayer this) jm_getWaypointRunnableLogHelper_0) jm_end_1 (JR.get-field f_pathFindingLayer this)))
        (JR.send this jm_finish_0))))))
(define (MultipassWaypointPathRunnable.jclassValue) MultipassWaypointPathRunnable%)
(JR.registerType "MultipassWaypointPathRunnable" MultipassWaypointPathRunnable%)

(JR.registerClass! MultipassWaypointPathRunnable% WaypointPathRunnableBase% #f)

(define (MultipassWaypointPathRunnable.jinit_0 this)
  (WaypointPathRunnableBase.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_basicArrayListUtil this (BasicArrayListUtil.jm_getInstance_0))
    (set-field! f_multipassState this (MultipassState.jnew_0))
    (set-field! f_done this #f)
    (set-field! f_list this (JR.send (JR.get-field f_basicArrayListUtil this) jm_getImmutableInstance_0))
    (set-field! f_pathFindingInfo this (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
    (set-field! f_FIRST_RUNNABLE this (MultipassWaypointPathRunnable_FirstRunnable.jnew_2 this this))
    (set-field! f_SECOND_RUNNABLE this (MultipassWaypointPathRunnable_SecondRunnable.jnew_2 this this))
    (set-field! f_END_RUNNABLE this (MultipassWaypointPathRunnable_EndRunnable.jnew_2 this this))
    (set-field! f_ALREADY_ENDED_RUNNABLE this (let* (
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
            (raise (JR.newException "RuntimeException")))))]
      [janon (new (class ARunnable% (super-new)
        (define/override (jm_run_0) (janon_m1 this))) [jclass "ARunnable"])])
    (JR.clinitChain ARunnable%)
    (ARunnable.jinit_0 janon)
    janon))
    (set-field! f_currentPassRunnable this (JR.get-field f_FIRST_RUNNABLE this))
    (let ()
      (let/ec jreturn (void))))
(define (MultipassWaypointPathRunnable.jnew_0)
  (JR.clinitChain WaypointPathRunnableBase%)
  (define this (new MultipassWaypointPathRunnable% [jclass "MultipassWaypointPathRunnable"]))
  (MultipassWaypointPathRunnable.jinit_0 this)
  this)

(define MultipassWaypointPathRunnable_FirstRunnable%
  (class ARunnable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.MultipassWaypointPathRunnable_FirstRunnable")
    (field [f_jouter JR.null])
    (field [f_multipassWaypointPathRunnable JR.null])
    (define/override (jm_run_0)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_multipassWaypointPathRunnable this) jm_processFirstRunnable_0))))))
(define (MultipassWaypointPathRunnable_FirstRunnable.jclassValue) MultipassWaypointPathRunnable_FirstRunnable%)
(JR.registerType "MultipassWaypointPathRunnable_FirstRunnable" MultipassWaypointPathRunnable_FirstRunnable%)

(JR.registerClass! MultipassWaypointPathRunnable_FirstRunnable% ARunnable% #f)

(define (MultipassWaypointPathRunnable_FirstRunnable.jinit_2 this _jouter _multipassWaypointPathRunnable)
  (ARunnable.jinit_0 this)
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter)
            (JR.set-field! f_multipassWaypointPathRunnable this _multipassWaypointPathRunnable))))
(define (MultipassWaypointPathRunnable_FirstRunnable.jnew_2 _jouter _multipassWaypointPathRunnable)
  (JR.clinitChain ARunnable%)
  (define this (new MultipassWaypointPathRunnable_FirstRunnable% [jclass "MultipassWaypointPathRunnable_FirstRunnable"]))
  (MultipassWaypointPathRunnable_FirstRunnable.jinit_2 this _jouter _multipassWaypointPathRunnable)
  this)


;    private boolean first = true;
(define MultipassWaypointPathRunnable_SecondRunnable%
  (class ARunnable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.MultipassWaypointPathRunnable_SecondRunnable")
    (field [f_jouter JR.null])
    (field [f_multipassWaypointPathRunnable JR.null])
    (define/override (jm_run_0)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_multipassWaypointPathRunnable this) jm_processSecondRunnable_0))))))
(define (MultipassWaypointPathRunnable_SecondRunnable.jclassValue) MultipassWaypointPathRunnable_SecondRunnable%)
(JR.registerType "MultipassWaypointPathRunnable_SecondRunnable" MultipassWaypointPathRunnable_SecondRunnable%)

(JR.registerClass! MultipassWaypointPathRunnable_SecondRunnable% ARunnable% #f)

(define (MultipassWaypointPathRunnable_SecondRunnable.jinit_2 this _jouter _multipassWaypointPathRunnable)
  (ARunnable.jinit_0 this)
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter)
            (JR.set-field! f_multipassWaypointPathRunnable this _multipassWaypointPathRunnable))))
(define (MultipassWaypointPathRunnable_SecondRunnable.jnew_2 _jouter _multipassWaypointPathRunnable)
  (JR.clinitChain ARunnable%)
  (define this (new MultipassWaypointPathRunnable_SecondRunnable% [jclass "MultipassWaypointPathRunnable_SecondRunnable"]))
  (MultipassWaypointPathRunnable_SecondRunnable.jinit_2 this _jouter _multipassWaypointPathRunnable)
  this)


(define MultipassWaypointPathRunnable_EndRunnable%
  (class ARunnable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.MultipassWaypointPathRunnable_EndRunnable")
    (field [f_jouter JR.null])
    (field [f_multipassWaypointPathRunnable JR.null])
    (define/override (jm_run_0)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_multipassWaypointPathRunnable this) jm_processEndRunnable_0))))))
(define (MultipassWaypointPathRunnable_EndRunnable.jclassValue) MultipassWaypointPathRunnable_EndRunnable%)
(JR.registerType "MultipassWaypointPathRunnable_EndRunnable" MultipassWaypointPathRunnable_EndRunnable%)

(JR.registerClass! MultipassWaypointPathRunnable_EndRunnable% ARunnable% #f)

(define (MultipassWaypointPathRunnable_EndRunnable.jinit_2 this _jouter _multipassWaypointPathRunnable)
  (ARunnable.jinit_0 this)
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter)
            (JR.set-field! f_multipassWaypointPathRunnable this _multipassWaypointPathRunnable))))
(define (MultipassWaypointPathRunnable_EndRunnable.jnew_2 _jouter _multipassWaypointPathRunnable)
  (JR.clinitChain ARunnable%)
  (define this (new MultipassWaypointPathRunnable_EndRunnable% [jclass "MultipassWaypointPathRunnable_EndRunnable"]))
  (MultipassWaypointPathRunnable_EndRunnable.jinit_2 this _jouter _multipassWaypointPathRunnable)
  this)




