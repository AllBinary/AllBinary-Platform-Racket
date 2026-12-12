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
  "./ABRunnable.rkt")
(provide (all-defined-out))
(provide (all-from-out "./ABRunnable.rkt"))

(define NullABRunnable%
  (class ABRunnable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.thread.NullABRunnable")
    (define/override (jm_isRunning_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))))
(define (NullABRunnable.jclassValue) NullABRunnable%)
(JR.registerType "NullABRunnable" NullABRunnable%)

(JR.registerClass! NullABRunnable% ABRunnable% #f)

(define NullABRunnable.jcell_instance 'jnone)
(define (NullABRunnable.jstatic_instance)
  (JR.clinitChain ABRunnable%)
  (when (eq? NullABRunnable.jcell_instance 'jnone) (set! NullABRunnable.jcell_instance (NullABRunnable.jnew_0)))
  NullABRunnable.jcell_instance)
(define (NullABRunnable.jsetstatic_instance value)
  (JR.clinitChain ABRunnable%) (set! NullABRunnable.jcell_instance value))

(define (NullABRunnable.jinit_0 this)
  (ABRunnable.jinit_0 this)
  (void))
(define (NullABRunnable.jnew_0)
  (JR.clinitChain ABRunnable%)
  (define this (new NullABRunnable% [jclass "NullABRunnable"]))
  (NullABRunnable.jinit_0 this)
  this)

(define (NullABRunnable.jm_getInstance_0)
  (JR.clinitChain ABRunnable%)
    (let ()
      (let/ec jreturn
        (jreturn (NullABRunnable.jstatic_instance)))))



