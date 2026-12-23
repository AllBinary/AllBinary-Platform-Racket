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
  "./PriorityRunnable.rkt")
(provide (all-defined-out))
(provide (all-from-out "./PriorityRunnable.rkt"))

(define NullPriorityRunnable%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.thread.NullPriorityRunnable")
    (define/public (jm_getPriority_0)
    (let ()
      (let/ec jreturn
        (jreturn 0))))
    (define/public (jm_isDone_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_run_0)
    (let ()
      (let/ec jreturn (void))))))
(define (NullPriorityRunnable.jclassValue) NullPriorityRunnable%)
(JR.registerType "NullPriorityRunnable" NullPriorityRunnable%)

(define (NullPriorityRunnable.jinit_0 this)
  (void))
(define (NullPriorityRunnable.jnew_0)
  (define this (new NullPriorityRunnable% [jclass "NullPriorityRunnable"]))
  (NullPriorityRunnable.jinit_0 this)
  this)



