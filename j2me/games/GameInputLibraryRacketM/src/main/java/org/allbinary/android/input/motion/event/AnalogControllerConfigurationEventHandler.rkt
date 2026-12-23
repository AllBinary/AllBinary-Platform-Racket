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
;; package org.allbinary.android.input.motion.event

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/util/event/EventStrings.rkt" (EventStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt"))

(define AnalogControllerConfigurationEventHandler%
  (class BasicEventHandler%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.input.motion.event.AnalogControllerConfigurationEventHandler")
    (field [f_list JR.null])
    (define/public (jm_addListener_1 _analogControllerConfigurationEventListenerInterface)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_list this) jm_contains_1 _analogControllerConfigurationEventListenerInterface))
            (begin
            (JR.send (JR.get-field f_list this) jm_add_1 _analogControllerConfigurationEventListenerInterface))))))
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
    (let ([_playerGameInput JR.null][_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.send (JR.get-field f_list this) jm_size_0))
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_FIRE_EVENT (EventStrings.jm_getInstance_0)) _e)))])
                (set! _playerGameInput (vector-ref (JR.get-field f_objectArray (JR.get-field f_list this)) _index))
                (JR.send _playerGameInput jm_onAnalogControllerConfigurationEvent_1 _eventObject))) (jloop)))))
        (super jm_fireEvent_1 _eventObject))))
    (define/override (jm_process_2 _eventObject _eventListenerInterface)
    (let ([_analogControllerConfigurationEventListenerInterface JR.null])
      (let/ec jreturn
        (set! _analogControllerConfigurationEventListenerInterface _eventListenerInterface)
        (JR.send _analogControllerConfigurationEventListenerInterface jm_onAnalogControllerConfigurationEvent_1 _eventObject))))))
(define (AnalogControllerConfigurationEventHandler.jclassValue) AnalogControllerConfigurationEventHandler%)
(JR.registerType "AnalogControllerConfigurationEventHandler" AnalogControllerConfigurationEventHandler%)

(JR.registerClass! AnalogControllerConfigurationEventHandler% BasicEventHandler% #f)

(define AnalogControllerConfigurationEventHandler.jcell_instance 'jnone)
(define (AnalogControllerConfigurationEventHandler.jstatic_instance)
  (JR.clinitChain BasicEventHandler%)
  (when (eq? AnalogControllerConfigurationEventHandler.jcell_instance 'jnone) (set! AnalogControllerConfigurationEventHandler.jcell_instance (AnalogControllerConfigurationEventHandler.jnew_0)))
  AnalogControllerConfigurationEventHandler.jcell_instance)
(define (AnalogControllerConfigurationEventHandler.jsetstatic_instance value)
  (JR.clinitChain BasicEventHandler%) (set! AnalogControllerConfigurationEventHandler.jcell_instance value))

(define (AnalogControllerConfigurationEventHandler.jinit_0 this)
  (BasicEventHandler.jinit_0 this)
    (set-field! f_list this (BasicArrayListD.jnew_0))
    (let ()
      (let/ec jreturn (void))))
(define (AnalogControllerConfigurationEventHandler.jnew_0)
  (JR.clinitChain BasicEventHandler%)
  (define this (new AnalogControllerConfigurationEventHandler% [jclass "AnalogControllerConfigurationEventHandler"]))
  (AnalogControllerConfigurationEventHandler.jinit_0 this)
  this)

(define (AnalogControllerConfigurationEventHandler.jm_getInstance_0)
  (JR.clinitChain BasicEventHandler%)
    (let ()
      (let/ec jreturn
        (jreturn (AnalogControllerConfigurationEventHandler.jstatic_instance)))))



