#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2009 AllBinary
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
;; package org.allbinary.android.input.motion

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define MotionEventProcessor%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.input.motion.MotionEventProcessor")
    (define/public (jm_process_1 _motionEvent)
    (let ()
      (let/ec jreturn (void))))))
(define (MotionEventProcessor.jclassValue) MotionEventProcessor%)
(JR.registerType "MotionEventProcessor" MotionEventProcessor%)

(define (MotionEventProcessor.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (MotionEventProcessor.jnew_0)
  (define this (new MotionEventProcessor% [jclass "MotionEventProcessor"]))
  (MotionEventProcessor.jinit_0 this)
  this)



