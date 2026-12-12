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
  "../../../java/lang/Thread.rkt")
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define ThreadUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.thread.ThreadUtil")
    (field [f_logUtil JR.null])
    (field [f_JOIN JR.null])
    (define/public (jm_isRunning_1 _thread)
    (let ()
      (let/ec jreturn
        (if (and (not (JR.null? _thread)) (JR.send _thread jm_isAlive_0))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_join_1 _thread)
    (let ()
      (let/ec jreturn
        (when (JR.send (ThreadUtil.jm_getInstance_0) jm_isRunning_1 _thread)
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Waiting for Thread To Join/End" this (JR.get-field f_JOIN this))
            (JR.send _thread jm_join_0))))))))
(define (ThreadUtil.jclassValue) ThreadUtil%)
(JR.registerType "ThreadUtil" ThreadUtil%)

(define ThreadUtil.jcell_instance 'jnone)
(define (ThreadUtil.jstatic_instance)
  (when (eq? ThreadUtil.jcell_instance 'jnone) (set! ThreadUtil.jcell_instance (ThreadUtil.jnew_0)))
  ThreadUtil.jcell_instance)
(define (ThreadUtil.jsetstatic_instance value) (set! ThreadUtil.jcell_instance value))

(define (ThreadUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_JOIN this "join")
  (void))
(define (ThreadUtil.jnew_0)
  (define this (new ThreadUtil% [jclass "ThreadUtil"]))
  (ThreadUtil.jinit_0 this)
  this)

(define (ThreadUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ThreadUtil.jstatic_instance)))))



