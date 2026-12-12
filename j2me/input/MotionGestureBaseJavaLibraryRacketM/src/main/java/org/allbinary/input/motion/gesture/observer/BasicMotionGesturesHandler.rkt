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
;; package org.allbinary.input.motion.gesture.observer

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt"))

(define BasicMotionGesturesHandler%
  (class BasicEventHandler%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler")
    (define/override (jm_process_2 _eventObject _eventListenerInterface)
    (let ([_baseMotionGestureEventListener JR.null])
      (let/ec jreturn
        (set! _baseMotionGestureEventListener _eventListenerInterface)
        (JR.send _baseMotionGestureEventListener jm_onMotionGestureEvent_1 _eventObject))))))
(define (BasicMotionGesturesHandler.jclassValue) BasicMotionGesturesHandler%)
(JR.registerType "BasicMotionGesturesHandler" BasicMotionGesturesHandler%)

(JR.registerClass! BasicMotionGesturesHandler% BasicEventHandler% #f)

(define BasicMotionGesturesHandler.jcell_SINGLETON 'jnone)
(define (BasicMotionGesturesHandler.jstatic_SINGLETON)
  (JR.clinitChain BasicEventHandler%)
  (when (eq? BasicMotionGesturesHandler.jcell_SINGLETON 'jnone) (set! BasicMotionGesturesHandler.jcell_SINGLETON (BasicMotionGesturesHandler.jnew_0)))
  BasicMotionGesturesHandler.jcell_SINGLETON)
(define (BasicMotionGesturesHandler.jsetstatic_SINGLETON value)
  (JR.clinitChain BasicEventHandler%) (set! BasicMotionGesturesHandler.jcell_SINGLETON value))

(define (BasicMotionGesturesHandler.jinit_0 this)
  (BasicEventHandler.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (BasicMotionGesturesHandler.jnew_0)
  (JR.clinitChain BasicEventHandler%)
  (define this (new BasicMotionGesturesHandler% [jclass "BasicMotionGesturesHandler"]))
  (BasicMotionGesturesHandler.jinit_0 this)
  this)

(define (BasicMotionGesturesHandler.jm_getInstance_0)
  (JR.clinitChain BasicEventHandler%)
    (let ()
      (let/ec jreturn
        (jreturn (BasicMotionGesturesHandler.jstatic_SINGLETON)))))



