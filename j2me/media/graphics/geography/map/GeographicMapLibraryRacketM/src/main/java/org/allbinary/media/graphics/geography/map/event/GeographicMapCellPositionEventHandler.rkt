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
;; package org.allbinary.media.graphics.geography.map.event

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt")
(lazy-require ["../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/util/event/EventStrings.rkt" (EventStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt"))

(define GeographicMapCellPositionEventHandler%
  (class BasicEventHandler%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventHandler")
    (field [f_list JR.null])
    (define/public (jm_addListener_1 _miniMapLayer)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_list this) jm_contains_1 _miniMapLayer))
            (begin
            (JR.send (JR.get-field f_list this) jm_add_1 _miniMapLayer))))))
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
    (let ([_miniMapLayer JR.null][_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.send (JR.get-field f_list this) jm_size_0))
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_FIRE_EVENT (EventStrings.jm_getInstance_0)) _e)))])
                (set! _miniMapLayer (JR.send (JR.get-field f_list this) jm_get_1 _index))
                (JR.send _miniMapLayer jm_onGeographicMapCellPositionEvent_1 _eventObject))) (jloop)))))
        (super jm_fireEvent_1 _eventObject))))
    (define/public (jm_fireRemoveEvent_1 _eventObject)
    (let ([_list JR.null][_miniMapLayer JR.null][_index JR.null][_eventListenerInterface JR.null][_geographicMapCellPositionEventListenerInterface JR.null][_size JR.null])
      (let/ec jreturn
        (set! _list (JR.get-field f_eventListenerInterfaceList this))
        (begin
            (set! _index (JR.send (JR.get-field f_list this) jm_size_0))
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_FIRE_EVENT (EventStrings.jm_getInstance_0)) _e)))])
                (set! _miniMapLayer (JR.send (JR.get-field f_list this) jm_get_1 _index))
                (JR.send _miniMapLayer jm_onRemoveGeographicMapCellPositionEvent_1 _eventObject))) (jloop)))))
        (set! _eventListenerInterface JR.null)
        (set! _geographicMapCellPositionEventListenerInterface JR.null)
        (set! _size (JR.send _list jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_FIRE_EVENT (EventStrings.jm_getInstance_0)) _e)))])
                (set! _eventListenerInterface (JR.send _list jm_get_1 _index))
                (set! _geographicMapCellPositionEventListenerInterface _eventListenerInterface)
                (JR.send _geographicMapCellPositionEventListenerInterface jm_onRemoveGeographicMapCellPositionEvent_1 _eventObject)))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/override (jm_process_2 _eventObject _eventListenerInterface)
    (let ([_geographicMapCellPositionEventListenerInterface JR.null])
      (let/ec jreturn
        (set! _geographicMapCellPositionEventListenerInterface _eventListenerInterface)
        (JR.send _geographicMapCellPositionEventListenerInterface jm_onGeographicMapCellPositionEvent_1 _eventObject))))))
(define (GeographicMapCellPositionEventHandler.jclassValue) GeographicMapCellPositionEventHandler%)
(JR.registerType "GeographicMapCellPositionEventHandler" GeographicMapCellPositionEventHandler%)

(JR.registerClass! GeographicMapCellPositionEventHandler% BasicEventHandler% #f)

(define GeographicMapCellPositionEventHandler.jcell_instance 'jnone)
(define (GeographicMapCellPositionEventHandler.jstatic_instance)
  (JR.clinitChain BasicEventHandler%)
  (when (eq? GeographicMapCellPositionEventHandler.jcell_instance 'jnone) (set! GeographicMapCellPositionEventHandler.jcell_instance (GeographicMapCellPositionEventHandler.jnew_0)))
  GeographicMapCellPositionEventHandler.jcell_instance)
(define (GeographicMapCellPositionEventHandler.jsetstatic_instance value)
  (JR.clinitChain BasicEventHandler%) (set! GeographicMapCellPositionEventHandler.jcell_instance value))

(define (GeographicMapCellPositionEventHandler.jinit_0 this)
  (BasicEventHandler.jinit_0 this)
    (set-field! f_list this (BasicArrayListD.jnew_0))
    (let ()
      (let/ec jreturn (void))))
(define (GeographicMapCellPositionEventHandler.jnew_0)
  (JR.clinitChain BasicEventHandler%)
  (define this (new GeographicMapCellPositionEventHandler% [jclass "GeographicMapCellPositionEventHandler"]))
  (GeographicMapCellPositionEventHandler.jinit_0 this)
  this)

(define (GeographicMapCellPositionEventHandler.jm_getInstance_0)
  (JR.clinitChain BasicEventHandler%)
    (let ()
      (let/ec jreturn
        (jreturn (GeographicMapCellPositionEventHandler.jstatic_instance)))))



