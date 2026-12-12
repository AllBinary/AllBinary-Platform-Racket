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
  "../../../java/lang/Runnable.rkt")
(provide (all-defined-out))

(define ARunnable%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.thread.ARunnable")
    (define/public (jm_run_0)
    (let ()
      (let/ec jreturn (void))))))
(define (ARunnable.jclassValue) ARunnable%)
(JR.registerType "ARunnable" ARunnable%)

(define (ARunnable.jinit_0 this)
  (void))
(define (ARunnable.jnew_0)
  (define this (new ARunnable% [jclass "ARunnable"]))
  (ARunnable.jinit_0 this)
  this)



