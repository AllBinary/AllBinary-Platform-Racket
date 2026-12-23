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
;; package org.allbinary.debug

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/lang/System.rkt"
  "../../../java/lang/Long.rkt"
  "./DebugInterface.rkt")
(lazy-require ["../../../android/os/Debug.rkt" (Debug.jm_startMethodTracing_2 Debug.jm_stopMethodTracing_0)])
(provide (all-defined-out))
(provide (all-from-out "./DebugInterface.rkt"))

(define AndroidDebug%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.debug.AndroidDebug")
    (field [f_startTime 0])
    (field [f_running #f])
    (field [f_bufferSize 0])
    (define/public (jm_start_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setStartTime_1 (JR.currentTimeMillis))
        (Debug.jm_startMethodTracing_2 "trace" (JR.get-field f_bufferSize this))
        (JR.send this jm_setRunning_1 #t))))
    (define/public (jm_stop_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_startTime this (Long.jstatic_MAX_VALUE))
        (Debug.jm_stopMethodTracing_0)
        (JR.send this jm_setRunning_1 #f))))
    (define/public (jm_getMaxTime_0)
    (let ()
      (let/ec jreturn
        (jreturn 120000))))
    (define/public (jm_setStartTime_1 _startTime)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_startTime this _startTime))))
    (define/public (jm_getStartTime_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_startTime this)))))
    (define/public (jm_setRunning_1 _running)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_running this _running))))
    (define/public (jm_isRunning_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_running this)))))))
(define (AndroidDebug.jclassValue) AndroidDebug%)
(JR.registerType "AndroidDebug" AndroidDebug%)

(define (AndroidDebug.jinit_0 this)
    (set-field! f_startTime this (Long.jstatic_MAX_VALUE))
    (set-field! f_running this #f)
    (set-field! f_bufferSize this (JR.i32 (* (JR.i32 (* 32 1024)) 1024)))
  (void))
(define (AndroidDebug.jnew_0)
  (define this (new AndroidDebug% [jclass "AndroidDebug"]))
  (AndroidDebug.jinit_0 this)
  this)



