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
  "../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt")
(lazy-require ["../../../../org/allbinary/logic/util/event/EventStrings.rkt" (EventStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt"))

(define CompleteMotionGestureInputEventHandler%
  (class BasicEventHandler%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.CompleteMotionGestureInputEventHandler")
    (field [f_list JR.null])
    (define/public (jm_addListener_1 _completeMotionGestureInputEventListener)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_list this) jm_contains_1 _completeMotionGestureInputEventListener))
            (begin
            (JR.send (JR.get-field f_list this) jm_add_1 _completeMotionGestureInputEventListener))))))
    (define/override (jm_removeAllListeners_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_list this) jm_clear_0)
        (super jm_removeAllListeners_0))))
    (define/override (jm_removeListener_1 _eventListenerInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_list this) jm_remove_1 _eventListenerInterface)
        (super jm_removeListener_1 _eventListenerInterface))))
    (define/override (jm_fireEvent_1 _eventObject)
    (let ([_completeMotionGestureInputEventListener JR.null][_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.send (JR.get-field f_list this) jm_size_0))
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_FIRE_EVENT (EventStrings.jm_getInstance_0)) _e)))])
                (set! _completeMotionGestureInputEventListener (vector-ref (JR.get-field f_objectArray (JR.get-field f_list this)) _index))
                (JR.send _completeMotionGestureInputEventListener jm_onCompleteMotionGestureInputEvent_1 _eventObject))) (jloop)))))
        (super jm_fireEvent_1 _eventObject))))
    (define/override (jm_process_2 _eventObject _eventListenerInterface)
    (let ([_completeMotionGestureInputEventListenerInterface JR.null])
      (let/ec jreturn
        (set! _completeMotionGestureInputEventListenerInterface _eventListenerInterface)
        (JR.send _completeMotionGestureInputEventListenerInterface jm_onCompleteMotionGestureInputEvent_1 _eventObject))))))
(define (CompleteMotionGestureInputEventHandler.jclassValue) CompleteMotionGestureInputEventHandler%)
(JR.registerType "CompleteMotionGestureInputEventHandler" CompleteMotionGestureInputEventHandler%)

(JR.registerClass! CompleteMotionGestureInputEventHandler% BasicEventHandler% #f)

(define CompleteMotionGestureInputEventHandler.jcell_SINGLETON 'jnone)
(define (CompleteMotionGestureInputEventHandler.jstatic_SINGLETON)
  (JR.clinitChain BasicEventHandler%)
  (when (eq? CompleteMotionGestureInputEventHandler.jcell_SINGLETON 'jnone) (set! CompleteMotionGestureInputEventHandler.jcell_SINGLETON (CompleteMotionGestureInputEventHandler.jnew_0)))
  CompleteMotionGestureInputEventHandler.jcell_SINGLETON)
(define (CompleteMotionGestureInputEventHandler.jsetstatic_SINGLETON value)
  (JR.clinitChain BasicEventHandler%) (set! CompleteMotionGestureInputEventHandler.jcell_SINGLETON value))

(define (CompleteMotionGestureInputEventHandler.jinit_0 this)
  (BasicEventHandler.jinit_0 this)
    (set-field! f_list this (BasicArrayListD.jnew_0))
    (let ()
      (let/ec jreturn (void))))
(define (CompleteMotionGestureInputEventHandler.jnew_0)
  (JR.clinitChain BasicEventHandler%)
  (define this (new CompleteMotionGestureInputEventHandler% [jclass "CompleteMotionGestureInputEventHandler"]))
  (CompleteMotionGestureInputEventHandler.jinit_0 this)
  this)

(define (CompleteMotionGestureInputEventHandler.jm_getInstance_0)
  (JR.clinitChain BasicEventHandler%)
    (let ()
      (let/ec jreturn
        (jreturn (CompleteMotionGestureInputEventHandler.jstatic_SINGLETON)))))



