#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.thread

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/lang/Thread.rkt"
  "../../../java/lang/Runnable.rkt")
(lazy-require ["../../../org/allbinary/TsUtil.rkt" (TsUtil.jm_getInstance_0)])
(lazy-require ["./NullPriorityRunnable.rkt" (NullPriorityRunnable.jnew_0)])
(provide (all-defined-out))

(define ThreadObjectUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.thread.ThreadObjectUtil")
    (field [f_NULL_PRIORITY_RUNNABLE JR.null])
    (define/public (jm_notifyObject_1 _anyType)
    (let ()
      (let/ec jreturn
        (JR.send _anyType jm_notify_0))))
    (define/public (jm_waitObject_1 _anyType)
    (let ()
      (let/ec jreturn
        (JR.send _anyType jm_wait_0))))
    (define/public (jm_waitObjectFor_2 _anyType _delay)
    (let ()
      (let/ec jreturn
        (JR.send (TsUtil.jm_getInstance_0) jm_waitFor_2 _anyType _delay))))
    (define/public (jm_processThread_1 _runnable)
    (let ([_thread JR.null])
      (let/ec jreturn
        (set! _thread (Thread.jnew_1 _runnable))
        (JR.send _thread jm_start_0))))))
(define (ThreadObjectUtil.jclassValue) ThreadObjectUtil%)
(JR.registerType "ThreadObjectUtil" ThreadObjectUtil%)

(define ThreadObjectUtil.jcell_instance 'jnone)
(define (ThreadObjectUtil.jstatic_instance)
  (when (eq? ThreadObjectUtil.jcell_instance 'jnone) (set! ThreadObjectUtil.jcell_instance (ThreadObjectUtil.jnew_0)))
  ThreadObjectUtil.jcell_instance)
(define (ThreadObjectUtil.jsetstatic_instance value) (set! ThreadObjectUtil.jcell_instance value))

(define (ThreadObjectUtil.jinit_0 this)
    (JR.set-field! f_NULL_PRIORITY_RUNNABLE this (NullPriorityRunnable.jnew_0))
  (void))
(define (ThreadObjectUtil.jnew_0)
  (define this (new ThreadObjectUtil% [jclass "ThreadObjectUtil"]))
  (ThreadObjectUtil.jinit_0 this)
  this)

(define (ThreadObjectUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ThreadObjectUtil.jstatic_instance)))))



