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

(define ScrolledMotionGesturesHandler%
  (class BasicEventHandler%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler")
    (define/override (jm_process_2 _eventObject _eventListenerInterface)
    (let ([_baseMotionGestureEventListener JR.null])
      (let/ec jreturn
        (set! _baseMotionGestureEventListener _eventListenerInterface)
        (JR.send _baseMotionGestureEventListener jm_onScrolledMotionGestureEvent_1 _eventObject))))))
(define (ScrolledMotionGesturesHandler.jclassValue) ScrolledMotionGesturesHandler%)
(JR.registerType "ScrolledMotionGesturesHandler" ScrolledMotionGesturesHandler%)

(JR.registerClass! ScrolledMotionGesturesHandler% BasicEventHandler% #f)

(define ScrolledMotionGesturesHandler.jcell_SINGLETON 'jnone)
(define (ScrolledMotionGesturesHandler.jstatic_SINGLETON)
  (JR.clinitChain BasicEventHandler%)
  (when (eq? ScrolledMotionGesturesHandler.jcell_SINGLETON 'jnone) (set! ScrolledMotionGesturesHandler.jcell_SINGLETON (ScrolledMotionGesturesHandler.jnew_0)))
  ScrolledMotionGesturesHandler.jcell_SINGLETON)
(define (ScrolledMotionGesturesHandler.jsetstatic_SINGLETON value)
  (JR.clinitChain BasicEventHandler%) (set! ScrolledMotionGesturesHandler.jcell_SINGLETON value))

(define (ScrolledMotionGesturesHandler.jinit_0 this)
  (BasicEventHandler.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ScrolledMotionGesturesHandler.jnew_0)
  (JR.clinitChain BasicEventHandler%)
  (define this (new ScrolledMotionGesturesHandler% [jclass "ScrolledMotionGesturesHandler"]))
  (ScrolledMotionGesturesHandler.jinit_0 this)
  this)

(define (ScrolledMotionGesturesHandler.jm_getInstance_0)
  (JR.clinitChain BasicEventHandler%)
    (let ()
      (let/ec jreturn
        (jreturn (ScrolledMotionGesturesHandler.jstatic_SINGLETON)))))



