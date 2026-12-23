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
;; package org.allbinary.logic.util.event.handler

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "./BasicEventHandlerInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/util/event/EventStrings.rkt" (EventStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./BasicEventHandlerInterface.rkt"))

(define BasicEventHandler%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.util.event.handler.BasicEventHandler")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_eventStrings JR.null])
    (field [f_eventListenerInterfaceList JR.null])
    (define/public (jm_removeAllListeners_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_eventListenerInterfaceList this (BasicArrayListD.jnew_0)))))
    (define/public (jm_addListeners_1 _vector)
    (let ([_eventListenerInterface JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _eventListenerInterface JR.null)
        (set! _size (JR.send _vector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _eventListenerInterface (JR.send _vector jm_get_1 _index))
            (JR.send this jm_addListenerInterface_1 _eventListenerInterface))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_removeListeners_1 _vector)
    (let ([_eventListenerInterface JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _eventListenerInterface JR.null)
        (set! _size (JR.send _vector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _eventListenerInterface (JR.send _vector jm_get_1 _index))
            (JR.send this jm_removeListener_1 _eventListenerInterface))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_addListenerSingleThreaded_1 _eventListenerInterface)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_eventListenerInterfaceList this) jm_contains_1 _eventListenerInterface))
            (begin
            (JR.send (JR.get-field f_eventListenerInterfaceList this) jm_add_1 _eventListenerInterface))))))
    (define/public (jm_addListenerInterface_1 _eventListenerInterface)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_eventListenerInterfaceList this) jm_contains_1 _eventListenerInterface))
            (begin
            (JR.send (JR.get-field f_eventListenerInterfaceList this) jm_add_1 _eventListenerInterface))))))
    (define/public (jm_removeListenerSingleThreaded_1 _eventListenerInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_eventListenerInterfaceList this) jm_remove_1 _eventListenerInterface))))
    (define/public (jm_removeListener_1 _eventListenerInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_eventListenerInterfaceList this) jm_remove_1 _eventListenerInterface))))
    (define/public (jm_fireEvent_1 _eventObject)
    (let ([_eventListenerInterface JR.null][_index JR.null])
      (let/ec jreturn
        (set! _eventListenerInterface JR.null)
        (set! _index 0)
        (let/ec jbreak (let jloop () (when (< _index (JR.send (JR.get-field f_eventListenerInterfaceList this) jm_size_0))
                (let/ec jcontinue
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_FIRE_EVENT (JR.get-field f_eventStrings this)) _e)))])
                (set! _eventListenerInterface (JR.send (JR.get-field f_eventListenerInterfaceList this) jm_get_1 _index))
                (JR.send this jm_process_2 _eventObject _eventListenerInterface))
            (set! _index (JR.i32 (+ _index 1)))) (jloop)))))))
    (define/public (jm_process_2 _eventObject _eventListenerInterface)
    (let ()
      (let/ec jreturn
        (JR.send _eventListenerInterface jm_onEvent_1 _eventObject))))
    (define/public (jm_getEventListenerInterfaceListP_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_eventListenerInterfaceList this)))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null][_eventListenerInterface JR.null][_index JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_TOTAL_LISTENERS (JR.get-field f_eventStrings this)))
        (JR.send _stringBuffer jm_appendint_1 (JR.send (JR.get-field f_eventListenerInterfaceList this) jm_size_0))
        (set! _eventListenerInterface JR.null)
        (set! _index 0)
        (let/ec jbreak (let jloop () (when (< _index (JR.send (JR.get-field f_eventListenerInterfaceList this) jm_size_0))
                (let/ec jcontinue
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_TOSTRING (JR.get-field f_commonStrings this)) _e)))])
                (set! _eventListenerInterface (JR.send (JR.get-field f_eventListenerInterfaceList this) jm_get_1 _index))
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_LISTENER_LABEL (JR.get-field f_eventStrings this)))
                (JR.send _stringBuffer jm_append_1 (JR.send _eventListenerInterface jm_toString_0)))
            (set! _index (JR.i32 (+ _index 1)))) (jloop))))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (BasicEventHandler.jclassValue) BasicEventHandler%)
(JR.registerType "BasicEventHandler" BasicEventHandler%)

(define (BasicEventHandler.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_eventStrings this (EventStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_eventListenerInterfaceList this (BasicArrayListD.jnew_0)))))
(define (BasicEventHandler.jnew_0)
  (define this (new BasicEventHandler% [jclass "BasicEventHandler"]))
  (BasicEventHandler.jinit_0 this)
  this)



