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
  "../../../java/lang/Runnable.rkt"
  "./ThreadPool.rkt")
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./ThreadPool.rkt"))

;This is mainly for network communications.
(define ImageThreadPool%
  (class ThreadPool%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.thread.ImageThreadPool")
    (define/override (jm_runTask_1 _task)
    (let ()
      (let/ec jreturn
        (super jm_runTask_1 _task))))
    (define/override (jm_startTask_1 _task)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_completedTask_1 _task)
    (let ()
      (let/ec jreturn (void))))))
(define (ImageThreadPool.jclassValue) ImageThreadPool%)
(JR.registerType "ImageThreadPool" ImageThreadPool%)

(JR.registerClass! ImageThreadPool% ThreadPool% #f)

(define ImageThreadPool.jcell_instance 'jnone)
(define (ImageThreadPool.jstatic_instance)
  (JR.clinitChain ThreadPool%)
  (when (eq? ImageThreadPool.jcell_instance 'jnone) (set! ImageThreadPool.jcell_instance (ImageThreadPool.jnew_3 "ImageLoader" 1 (ThreadPool.jstatic_NORMAL_PRIORITY))))
  ImageThreadPool.jcell_instance)
(define (ImageThreadPool.jsetstatic_instance value)
  (JR.clinitChain ThreadPool%) (set! ImageThreadPool.jcell_instance value))

(define (ImageThreadPool.jinit_3 this _poolName _numThreads _priority)
  (ThreadPool.jinit_3 this _poolName _numThreads _priority)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (ImageThreadPool.jnew_3 _poolName _numThreads _priority)
  (JR.clinitChain ThreadPool%)
  (define this (new ImageThreadPool% [jclass "ImageThreadPool"]))
  (ImageThreadPool.jinit_3 this _poolName _numThreads _priority)
  this)

(define (ImageThreadPool.jm_getInstance_0)
  (JR.clinitChain ThreadPool%)
    (let ()
      (let/ec jreturn
        (jreturn (ImageThreadPool.jstatic_instance)))))



