#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./CompleteMotionGestureInputEventListenerInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./CompleteMotionGestureInputEventListenerInterface.rkt"))

(define CompleteMotionGestureInputEventListener%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.CompleteMotionGestureInputEventListener")
    (define/public (jm_onEvent_1 _eventObject)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_onCompleteMotionGestureInputEvent_1 _completeMotionGestureInputEvent)
    (let ()
      (let/ec jreturn (void))))))
(define (CompleteMotionGestureInputEventListener.jclassValue) CompleteMotionGestureInputEventListener%)
(JR.registerType "CompleteMotionGestureInputEventListener" CompleteMotionGestureInputEventListener%)

(define (CompleteMotionGestureInputEventListener.jinit_0 this)
  (void))
(define (CompleteMotionGestureInputEventListener.jnew_0)
  (define this (new CompleteMotionGestureInputEventListener% [jclass "CompleteMotionGestureInputEventListener"]))
  (CompleteMotionGestureInputEventListener.jinit_0 this)
  this)



