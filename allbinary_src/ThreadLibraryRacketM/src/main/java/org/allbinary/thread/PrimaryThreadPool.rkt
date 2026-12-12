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
;; package org.allbinary.thread

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/lang/System.rkt"
  "../../../java/lang/Runnable.rkt"
  "./ThreadPool.rkt")
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ThreadPool.rkt"))

(define PrimaryThreadPool%
  (class ThreadPool%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.thread.PrimaryThreadPool")
    (define/override (jm_runTask_1 _task)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 _task)) jm_appendlong_1 (JR.currentTimeMillis)) jm_toString_0) this (JR.get-field f_ADD_TASK (JR.get-field f_threadPoolStrings this)))
        (super jm_runTask_1 _task))))
    (define/override (jm_startTask_1 _task)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_START_TASK (JR.get-field f_threadPoolStrings this))) jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 _task)) jm_toString_0) this (JR.get-field f_RUN (JR.get-field f_commonStrings this))))))
    (define/override (jm_completedTask_1 _task)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_COMPLETE_TASK (JR.get-field f_threadPoolStrings this))) jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 _task)) jm_toString_0) this (JR.get-field f_RUN (JR.get-field f_commonStrings this))))))))
(define (PrimaryThreadPool.jclassValue) PrimaryThreadPool%)
(JR.registerType "PrimaryThreadPool" PrimaryThreadPool%)

(JR.registerClass! PrimaryThreadPool% ThreadPool% #f)

(define PrimaryThreadPool.jcell_THREAD_POOL 'jnone)
(define (PrimaryThreadPool.jstatic_THREAD_POOL)
  (JR.clinitChain ThreadPool%)
  (when (eq? PrimaryThreadPool.jcell_THREAD_POOL 'jnone) (set! PrimaryThreadPool.jcell_THREAD_POOL (ThreadPool.jnew_3 "Primary" 1 (ThreadPool.jstatic_NORMAL_PRIORITY))))
  PrimaryThreadPool.jcell_THREAD_POOL)
(define (PrimaryThreadPool.jsetstatic_THREAD_POOL value)
  (JR.clinitChain ThreadPool%) (set! PrimaryThreadPool.jcell_THREAD_POOL value))

(define (PrimaryThreadPool.jinit_3 this _poolName _numThreads _priority)
  (ThreadPool.jinit_3 this _poolName _numThreads _priority)
    (let ()
      (let/ec jreturn
        (void))))
(define (PrimaryThreadPool.jnew_3 _poolName _numThreads _priority)
  (JR.clinitChain ThreadPool%)
  (define this (new PrimaryThreadPool% [jclass "PrimaryThreadPool"]))
  (PrimaryThreadPool.jinit_3 this _poolName _numThreads _priority)
  this)

(define (PrimaryThreadPool.jm_getInstance_0)
  (JR.clinitChain ThreadPool%)
    (let ()
      (let/ec jreturn
        (jreturn (PrimaryThreadPool.jstatic_THREAD_POOL)))))



