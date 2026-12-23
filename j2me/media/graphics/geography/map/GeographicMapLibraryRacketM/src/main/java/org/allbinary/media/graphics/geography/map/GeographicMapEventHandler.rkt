#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary.media.graphics.geography.map

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/util/event/EventStrings.rkt" (EventStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt"))

(define GeographicMapEventHandler%
  (class BasicEventHandler%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.GeographicMapEventHandler")
    (field [f_list JR.null])
    (define/public (jm_addListener_1 _gameLayer)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_list this) jm_contains_1 _gameLayer))
            (begin
            (JR.send (JR.get-field f_list this) jm_add_1 _gameLayer))))))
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
    (define/public (jm_fireEvent_0)
    (let ([_gameLayer JR.null][_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.send (JR.get-field f_list this) jm_size_0))
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_FIRE_EVENT (EventStrings.jm_getInstance_0)) _e)))])
                (set! _gameLayer (JR.send (JR.get-field f_list this) jm_get_1 _index))
                (JR.send _gameLayer jm_move_0))) (jloop))))))))))
(define (GeographicMapEventHandler.jclassValue) GeographicMapEventHandler%)
(JR.registerType "GeographicMapEventHandler" GeographicMapEventHandler%)

(JR.registerClass! GeographicMapEventHandler% BasicEventHandler% #f)

(define GeographicMapEventHandler.jcell_instance 'jnone)
(define (GeographicMapEventHandler.jstatic_instance)
  (JR.clinitChain BasicEventHandler%)
  (when (eq? GeographicMapEventHandler.jcell_instance 'jnone) (set! GeographicMapEventHandler.jcell_instance (GeographicMapEventHandler.jnew_0)))
  GeographicMapEventHandler.jcell_instance)
(define (GeographicMapEventHandler.jsetstatic_instance value)
  (JR.clinitChain BasicEventHandler%) (set! GeographicMapEventHandler.jcell_instance value))

(define (GeographicMapEventHandler.jinit_0 this)
  (BasicEventHandler.jinit_0 this)
    (set-field! f_list this (BasicArrayListD.jnew_0))
    (let ()
      (let/ec jreturn (void))))
(define (GeographicMapEventHandler.jnew_0)
  (JR.clinitChain BasicEventHandler%)
  (define this (new GeographicMapEventHandler% [jclass "GeographicMapEventHandler"]))
  (GeographicMapEventHandler.jinit_0 this)
  this)

(define (GeographicMapEventHandler.jm_getInstance_0)
  (JR.clinitChain BasicEventHandler%)
    (let ()
      (let/ec jreturn
        (jreturn (GeographicMapEventHandler.jstatic_instance)))))



