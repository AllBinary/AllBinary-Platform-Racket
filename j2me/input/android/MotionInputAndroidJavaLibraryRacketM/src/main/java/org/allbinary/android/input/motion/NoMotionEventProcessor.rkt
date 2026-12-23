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
  "../../../../../allbinary_java.rkt"
  "./MotionEventProcessor.rkt")
(provide (all-defined-out))
(provide (all-from-out "./MotionEventProcessor.rkt"))

(define NoMotionEventProcessor%
  (class MotionEventProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.input.motion.NoMotionEventProcessor")))
(define (NoMotionEventProcessor.jclassValue) NoMotionEventProcessor%)
(JR.registerType "NoMotionEventProcessor" NoMotionEventProcessor%)

(JR.registerClass! NoMotionEventProcessor% MotionEventProcessor% #f)

(define NoMotionEventProcessor.jcell_SINGLETON 'jnone)
(define (NoMotionEventProcessor.jstatic_SINGLETON)
  (JR.clinitChain MotionEventProcessor%)
  (when (eq? NoMotionEventProcessor.jcell_SINGLETON 'jnone) (set! NoMotionEventProcessor.jcell_SINGLETON (MotionEventProcessor.jnew_0)))
  NoMotionEventProcessor.jcell_SINGLETON)
(define (NoMotionEventProcessor.jsetstatic_SINGLETON value)
  (JR.clinitChain MotionEventProcessor%) (set! NoMotionEventProcessor.jcell_SINGLETON value))

(define (NoMotionEventProcessor.jinit_0 this)
  (MotionEventProcessor.jinit_0 this)
  (void))
(define (NoMotionEventProcessor.jnew_0)
  (JR.clinitChain MotionEventProcessor%)
  (define this (new NoMotionEventProcessor% [jclass "NoMotionEventProcessor"]))
  (NoMotionEventProcessor.jinit_0 this)
  this)

(define (NoMotionEventProcessor.jm_getInstance_0)
  (JR.clinitChain MotionEventProcessor%)
    (let ()
      (let/ec jreturn
        (jreturn (NoMotionEventProcessor.jstatic_SINGLETON)))))



