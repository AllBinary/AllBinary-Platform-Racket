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

(define MusicThreadPool%
  (class ThreadPool%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.thread.MusicThreadPool")
    (define/override (jm_runTask_1 _task)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 _task)) jm_appendlong_1 (JR.currentTimeMillis)) jm_toString_0) this (JR.get-field f_ADD_TASK (JR.get-field f_threadPoolStrings this)))
        (super jm_runTask_1 _task))))
    (define/override (jm_startTask_1 _task)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_START_TASK (JR.get-field f_threadPoolStrings this))) jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 _task)) jm_appendlong_1 (JR.currentTimeMillis)) jm_toString_0) this (JR.get-field f_RUN (JR.get-field f_commonStrings this))))))
    (define/override (jm_completedTask_1 _task)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_COMPLETE_TASK (JR.get-field f_threadPoolStrings this))) jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 _task)) jm_appendlong_1 (JR.currentTimeMillis)) jm_toString_0) this (JR.get-field f_RUN (JR.get-field f_commonStrings this))))))))
(define (MusicThreadPool.jclassValue) MusicThreadPool%)
(JR.registerType "MusicThreadPool" MusicThreadPool%)

(JR.registerClass! MusicThreadPool% ThreadPool% #f)

(define MusicThreadPool.jcell_THREAD_POOL 'jnone)
(define (MusicThreadPool.jstatic_THREAD_POOL)
  (JR.clinitChain ThreadPool%)
  (when (eq? MusicThreadPool.jcell_THREAD_POOL 'jnone) (set! MusicThreadPool.jcell_THREAD_POOL (ThreadPool.jnew_3 "Music" 2 (ThreadPool.jstatic_NORMAL_PRIORITY))))
  MusicThreadPool.jcell_THREAD_POOL)
(define (MusicThreadPool.jsetstatic_THREAD_POOL value)
  (JR.clinitChain ThreadPool%) (set! MusicThreadPool.jcell_THREAD_POOL value))

(define (MusicThreadPool.jinit_3 this _poolName _numThreads _priority)
  (ThreadPool.jinit_3 this _poolName _numThreads _priority)
    (let ()
      (let/ec jreturn
        (void))))
(define (MusicThreadPool.jnew_3 _poolName _numThreads _priority)
  (JR.clinitChain ThreadPool%)
  (define this (new MusicThreadPool% [jclass "MusicThreadPool"]))
  (MusicThreadPool.jinit_3 this _poolName _numThreads _priority)
  this)

(define (MusicThreadPool.jm_getInstance_0)
  (JR.clinitChain ThreadPool%)
    (let ()
      (let/ec jreturn
        (jreturn (MusicThreadPool.jstatic_THREAD_POOL)))))



