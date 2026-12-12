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

;This is mainly for network communications.
(define SecondaryThreadPool%
  (class ThreadPool%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.thread.SecondaryThreadPool")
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
(define (SecondaryThreadPool.jclassValue) SecondaryThreadPool%)
(JR.registerType "SecondaryThreadPool" SecondaryThreadPool%)

(JR.registerClass! SecondaryThreadPool% ThreadPool% #f)

(define SecondaryThreadPool.jcell_instance 'jnone)
(define (SecondaryThreadPool.jstatic_instance)
  (JR.clinitChain ThreadPool%)
  (when (eq? SecondaryThreadPool.jcell_instance 'jnone) (set! SecondaryThreadPool.jcell_instance (SecondaryThreadPool.jnew_3 "Secondary" 1 (ThreadPool.jstatic_NORMAL_PRIORITY))))
  SecondaryThreadPool.jcell_instance)
(define (SecondaryThreadPool.jsetstatic_instance value)
  (JR.clinitChain ThreadPool%) (set! SecondaryThreadPool.jcell_instance value))

(define (SecondaryThreadPool.jinit_3 this _poolName _numThreads _priority)
  (ThreadPool.jinit_3 this _poolName _numThreads _priority)
    (let ()
      (let/ec jreturn
        (void))))
(define (SecondaryThreadPool.jnew_3 _poolName _numThreads _priority)
  (JR.clinitChain ThreadPool%)
  (define this (new SecondaryThreadPool% [jclass "SecondaryThreadPool"]))
  (SecondaryThreadPool.jinit_3 this _poolName _numThreads _priority)
  this)

(define (SecondaryThreadPool.jm_getInstance_0)
  (JR.clinitChain ThreadPool%)
    (let ()
      (let/ec jreturn
        (jreturn (SecondaryThreadPool.jstatic_instance)))))



