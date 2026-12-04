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
        (set-field! f_runningP this _isRunning)
        (when (get-field f_runningP this)
            (begin
            (send this jm_reset_0)
            (set-field! f_done this #f))))))
    (define/override (jm_run_0)
    (let ([_logUtil JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) #t) (lambda (_e)
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (send _logUtil jm_put_4 (get-field f_EXCEPTION _commonStrings) this (get-field f_RUN _commonStrings) _e)
            (send this jm_setRunning_1 #f))])
            (send (get-field f_currentPassRunnable this) jm_run_0)))))
    (define/public (jm_reset2_0)
    (let ()
      (let/ec jreturn
        (set-field! f_step (get-field f_multipassState this) 0)
        (set-field! f_iteration (get-field f_multipassState this) 0)
        (set-field! f_iteration2 (get-field f_multipassState this) 0)
        (set-field! f_pathFindingInfo this (get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))))
    (define/public (jm_finish_0)
    (let ()
      (let/ec jreturn
        (send this jm_reset2_0)
        (set-field! f_currentPassRunnable this (get-field f_ALREADY_ENDED_RUNNABLE this))
        (set-field! f_done this #t))))
    (define/override (jm_isDone_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_done this)))))
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
        (send this jm_reset2_0)
        (set-field! f_currentPassRunnable this (get-field f_FIRST_RUNNABLE this))
        (set-field! f_done this #f))))
    (define/public (jm_processFirstRunnable_0)
    (let ([_geographicMapCellPosition JR.null][_localPathFindingInfo JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) #t) (lambda (_e)
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (send (get-field f_logUtil this) jm_put_4 (get-field f_EXCEPTION _commonStrings) this (get-field f_RUN _commonStrings) _e)
            (send this jm_setRunning_1 #f)
            (send this jm_finish_0))])
            (JR.className (JR.className (get-field f_pathFindingLayer this)))
            (send this jm_reset2_0)
            (set! _geographicMapCellPosition (JR.className (get-field f_pathFindingLayer this)))
            (when (JR.null? _geographicMapCellPosition)
                (begin
                (raise (JR.newException "Exception" "Should never be running here"))))
            (set-field! f_pathFindingInfo this (JR.className (JR.className (JR.className (get-field f_targetPathFindingLayer this)))))
            (set! _localPathFindingInfo (get-field f_pathFindingInfo this))
            (set-field! f_list this (JR.className (JR.className (JR.className (get-field f_targetPathFindingLayer this)))))
            (if (not (eq? (get-field f_list this) (send (get-field f_basicArrayListUtil this) jm_getImmutableInstance_0)))
                (begin
                (send (get-field f_END_RUNNABLE this) jm_run_0))
                (begin
                (set-field! f_currentPassRunnable this (get-field f_SECOND_RUNNABLE this))))))))
    (define/public (jm_processSecondRunnable_0)
    (let ([_geographicMapCellPosition JR.null][_localPathFindingInfo JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) #t) (lambda (_e)
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (send (get-field f_logUtil this) jm_put_4 (get-field f_EXCEPTION _commonStrings) this (get-field f_RUN _commonStrings) _e)
            (send this jm_setRunning_1 #f)
            (send this jm_finish_0))])
            (set! _geographicMapCellPosition (JR.className (get-field f_pathFindingLayer this)))
            (set! _localPathFindingInfo (get-field f_pathFindingInfo this))
            (set-field! f_list this (JR.className (JR.className (JR.className (get-field f_targetPathFindingLayer this)))))
            (when (not (eq? (get-field f_list this) (send (get-field f_basicArrayListUtil this) jm_getImmutableInstance_0)))
                (begin
                (send (get-field f_END_RUNNABLE this) jm_run_0)))))))
    (define/public (jm_processEndRunnable_0)
    (let ([_waypointBehavior JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) #t) (lambda (_e)
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (send (get-field f_logUtil this) jm_put_4 (get-field f_EXCEPTION _commonStrings) this (get-field f_RUN _commonStrings) _e)
            (send this jm_setRunning_1 #f))])
            (set! _waypointBehavior (JR.className (get-field f_pathFindingLayer this)))
            (send _waypointBehavior jm_setWaypointPathsList_1 (get-field f_list this))
            (JR.className (JR.className (get-field f_pathFindingLayer this))))
        (send this jm_finish_0))))))
(define (MultipassWaypointPathRunnable.jclassValue) MultipassWaypointPathRunnable%)

(JR.registerClass! MultipassWaypointPathRunnable% WaypointPathRunnableBase% #f)

(define (MultipassWaypointPathRunnable.jinit_0 this)
  (WaypointPathRunnableBase.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_basicArrayListUtil this (BasicArrayListUtil.jm_getInstance_0))
    (set-field! f_multipassState this (MultipassState.jnew_0))
    (set-field! f_done this #f)
    (set-field! f_list this (send (get-field f_basicArrayListUtil this) jm_getImmutableInstance_0))
    (set-field! f_pathFindingInfo this (get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
    (set-field! f_FIRST_RUNNABLE this (MultipassWaypointPathRunnable_FirstRunnable.jnew_1 this))
    (set-field! f_SECOND_RUNNABLE this (MultipassWaypointPathRunnable_SecondRunnable.jnew_1 this))
    (set-field! f_END_RUNNABLE this (MultipassWaypointPathRunnable_EndRunnable.jnew_1 this))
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
    (set-field! f_currentPassRunnable this (get-field f_FIRST_RUNNABLE this))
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
    (field [f_multipassWaypointPathRunnable JR.null])
    (define/override (jm_run_0)
    (let ()
      (let/ec jreturn
            (send (get-field f_multipassWaypointPathRunnable this) jm_processFirstRunnable_0))))))
(define (MultipassWaypointPathRunnable_FirstRunnable.jclassValue) MultipassWaypointPathRunnable_FirstRunnable%)

(JR.registerClass! MultipassWaypointPathRunnable_FirstRunnable% ARunnable% #f)

(define (MultipassWaypointPathRunnable_FirstRunnable.jinit_1 this _multipassWaypointPathRunnable)
  (ARunnable.jinit_0 this)
        
    (let ()
      (let/ec jreturn
            (set-field! f_multipassWaypointPathRunnable this _multipassWaypointPathRunnable))))
(define (MultipassWaypointPathRunnable_FirstRunnable.jnew_1 _multipassWaypointPathRunnable)
  (JR.clinitChain ARunnable%)
  (define this (new MultipassWaypointPathRunnable_FirstRunnable% [jclass "MultipassWaypointPathRunnable_FirstRunnable"]))
  (MultipassWaypointPathRunnable_FirstRunnable.jinit_1 this _multipassWaypointPathRunnable)
  this)


;    private boolean first = true;
(define MultipassWaypointPathRunnable_SecondRunnable%
  (class ARunnable%
    (super-new)
    (field [f_multipassWaypointPathRunnable JR.null])
    (define/override (jm_run_0)
    (let ()
      (let/ec jreturn
            (send (get-field f_multipassWaypointPathRunnable this) jm_processSecondRunnable_0))))))
(define (MultipassWaypointPathRunnable_SecondRunnable.jclassValue) MultipassWaypointPathRunnable_SecondRunnable%)

(JR.registerClass! MultipassWaypointPathRunnable_SecondRunnable% ARunnable% #f)

(define (MultipassWaypointPathRunnable_SecondRunnable.jinit_1 this _multipassWaypointPathRunnable)
  (ARunnable.jinit_0 this)
        
    (let ()
      (let/ec jreturn
            (set-field! f_multipassWaypointPathRunnable this _multipassWaypointPathRunnable))))
(define (MultipassWaypointPathRunnable_SecondRunnable.jnew_1 _multipassWaypointPathRunnable)
  (JR.clinitChain ARunnable%)
  (define this (new MultipassWaypointPathRunnable_SecondRunnable% [jclass "MultipassWaypointPathRunnable_SecondRunnable"]))
  (MultipassWaypointPathRunnable_SecondRunnable.jinit_1 this _multipassWaypointPathRunnable)
  this)


(define MultipassWaypointPathRunnable_EndRunnable%
  (class ARunnable%
    (super-new)
    (field [f_multipassWaypointPathRunnable JR.null])
    (define/override (jm_run_0)
    (let ()
      (let/ec jreturn
            (send (get-field f_multipassWaypointPathRunnable this) jm_processEndRunnable_0))))))
(define (MultipassWaypointPathRunnable_EndRunnable.jclassValue) MultipassWaypointPathRunnable_EndRunnable%)

(JR.registerClass! MultipassWaypointPathRunnable_EndRunnable% ARunnable% #f)

(define (MultipassWaypointPathRunnable_EndRunnable.jinit_1 this _multipassWaypointPathRunnable)
  (ARunnable.jinit_0 this)
        
    (let ()
      (let/ec jreturn
            (set-field! f_multipassWaypointPathRunnable this _multipassWaypointPathRunnable))))
(define (MultipassWaypointPathRunnable_EndRunnable.jnew_1 _multipassWaypointPathRunnable)
  (JR.clinitChain ARunnable%)
  (define this (new MultipassWaypointPathRunnable_EndRunnable% [jclass "MultipassWaypointPathRunnable_EndRunnable"]))
  (MultipassWaypointPathRunnable_EndRunnable.jinit_1 this _multipassWaypointPathRunnable)
  this)




