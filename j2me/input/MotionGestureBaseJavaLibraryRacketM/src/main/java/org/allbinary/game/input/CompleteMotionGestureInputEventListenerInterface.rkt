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
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/logic/util/event/EventListenerInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/logic/util/event/EventListenerInterface.rkt"))

(define CompleteMotionGestureInputEventListenerInterface%
  (class JObject%
    (super-new)
    (define/public (jm_onCompleteMotionGestureInputEvent_1 _completeMotionGestureInputEvent)
      (raise (JR.newException "AbstractMethodError" "onCompleteMotionGestureInputEvent")))))
(define (CompleteMotionGestureInputEventListenerInterface.jclassValue) CompleteMotionGestureInputEventListenerInterface%)

(define (CompleteMotionGestureInputEventListenerInterface.jinit_0 this)
  (void))
(define (CompleteMotionGestureInputEventListenerInterface.jnew_0)
  (define this (new CompleteMotionGestureInputEventListenerInterface% [jclass "CompleteMotionGestureInputEventListenerInterface"]))
  (CompleteMotionGestureInputEventListenerInterface.jinit_0 this)
  this)



