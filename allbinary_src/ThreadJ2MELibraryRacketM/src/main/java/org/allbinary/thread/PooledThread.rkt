#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
;; package org.allbinary.thread

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/lang/Thread.rkt"
  "../../../java/lang/Runnable.rkt")
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./ThreadObjectUtil.rkt" (ThreadObjectUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define PooledThread%
  (class Thread%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.thread.PooledThread")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_threadObjectUtil JR.null])
    (field [f_threadPool JR.null])
    (field [f_INTERRUPT_EXCEPTION JR.null])
    (define/override (jm_run_0)
    (let ([_task2 JR.null][_logUtil JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_threadPool this) jm_threadStarted_0)
        (let/ec jbreak (let jloop () (when #t
                (let/ec jcontinue
            (set! _task2 (JR.get-field f_NULL_PRIORITY_RUNNABLE (JR.get-field f_threadObjectUtil this)))
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "InterruptedException")) (lambda (jerror) (let ([_ex (JR.caughtThrowable jerror)])
                (set! _logUtil (LogUtil.jm_getInstance_0))
                (JR.send _logUtil jm_putF_3 (JR.get-field f_INTERRUPT_EXCEPTION this) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)))
                (jbreak (void))))])
                (set! _task2 (JR.send (JR.get-field f_threadPool this) jm_getTask_0))
                (JR.set-field! f_runningTask (JR.get-field f_threadPool this) #t)
                (JR.send (JR.get-field f_threadPool this) jm_startTask_1 _task2))
            (when (eq? _task2 (JR.get-field f_NULL_PRIORITY_RUNNABLE (JR.get-field f_threadObjectUtil this)))
                (begin
                (jbreak (void))))
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (set! _logUtil (LogUtil.jm_getInstance_0))
                (JR.send _logUtil jm_put_4 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_EXCEPTION_LABEL (JR.get-field f_commonStrings this))) jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 _task2)) jm_toString_0) this (JR.get-field f_RUN (JR.get-field f_commonStrings this)) _e)))])
                (JR.send _task2 jm_run_0)
                (JR.send (JR.get-field f_threadPool this) jm_completedTask_1 _task2)
                (JR.set-field! f_runningTask (JR.get-field f_threadPool this) #f))) (jloop))))
        (JR.send (JR.get-field f_threadPool this) jm_threadStopped_0))))))
(define (PooledThread.jclassValue) PooledThread%)
(JR.registerType "PooledThread" PooledThread%)

(define (PooledThread.jinit_1 this _threadPool)
  (JR.superInit this 'jsuper_1 (JR.send _threadPool jm_createName_0))
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_threadObjectUtil this (ThreadObjectUtil.jm_getInstance_0))
    
    (set-field! f_INTERRUPT_EXCEPTION this "Exit InterruptedException")
    (let ()
      (let/ec jreturn
        (void)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (JR.set-field! f_threadPool this _threadPool))))
(define (PooledThread.jnew_1 _threadPool)
  (define this (new PooledThread% [jclass "PooledThread"]))
  (PooledThread.jinit_1 this _threadPool)
  this)



