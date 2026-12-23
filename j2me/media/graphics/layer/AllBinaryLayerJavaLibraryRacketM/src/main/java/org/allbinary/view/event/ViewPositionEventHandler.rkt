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
;; package org.allbinary.view.event

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt")
(lazy-require ["../../../../org/allbinary/logic/util/event/EventStrings.rkt" (EventStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt"))

(define ViewPositionEventHandler%
  (class BasicEventHandler%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.view.event.ViewPositionEventHandler")
    (field [f_list JR.null])
    (define/public (jm_addListener_1 _layerInterface)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_list this) jm_contains_1 _layerInterface))
            (begin
            (JR.send (JR.get-field f_list this) jm_add_1 _layerInterface))))))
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
    (let ([_layerInterface JR.null][_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.send (JR.get-field f_list this) jm_size_0))
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_FIRE_EVENT (EventStrings.jm_getInstance_0)) _e)))])
                (set! _layerInterface (vector-ref (JR.get-field f_objectArray (JR.get-field f_list this)) _index))
                (JR.send _layerInterface jm_onChangeEvent_1 _eventObject))) (jloop)))))
        (super jm_fireEvent_1 _eventObject))))
    (define/override (jm_process_2 _eventObject _eventListenerInterface)
    (let ([_viewPositionEventListenerInterface JR.null])
      (let/ec jreturn
        (set! _viewPositionEventListenerInterface _eventListenerInterface)
        (JR.send _viewPositionEventListenerInterface jm_onChangeEvent_1 _eventObject))))))
(define (ViewPositionEventHandler.jclassValue) ViewPositionEventHandler%)
(JR.registerType "ViewPositionEventHandler" ViewPositionEventHandler%)

(JR.registerClass! ViewPositionEventHandler% BasicEventHandler% #f)

(define ViewPositionEventHandler.jcell_SINGLETON 'jnone)
(define (ViewPositionEventHandler.jstatic_SINGLETON)
  (JR.clinitChain BasicEventHandler%)
  (when (eq? ViewPositionEventHandler.jcell_SINGLETON 'jnone) (set! ViewPositionEventHandler.jcell_SINGLETON (ViewPositionEventHandler.jnew_0)))
  ViewPositionEventHandler.jcell_SINGLETON)
(define (ViewPositionEventHandler.jsetstatic_SINGLETON value)
  (JR.clinitChain BasicEventHandler%) (set! ViewPositionEventHandler.jcell_SINGLETON value))

(define (ViewPositionEventHandler.jinit_0 this)
  (BasicEventHandler.jinit_0 this)
    (set-field! f_list this (BasicArrayListD.jnew_0))
    (let ()
      (let/ec jreturn (void))))
(define (ViewPositionEventHandler.jnew_0)
  (JR.clinitChain BasicEventHandler%)
  (define this (new ViewPositionEventHandler% [jclass "ViewPositionEventHandler"]))
  (ViewPositionEventHandler.jinit_0 this)
  this)

(define (ViewPositionEventHandler.jm_getInstance_0)
  (JR.clinitChain BasicEventHandler%)
    (let ()
      (let/ec jreturn
        (jreturn (ViewPositionEventHandler.jstatic_SINGLETON)))))



