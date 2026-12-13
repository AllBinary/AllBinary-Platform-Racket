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
;; package org.allbinary.game.tracking

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt"))

(define TrackingEventHandler%
  (class BasicEventHandler%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.tracking.TrackingEventHandler")
    (define/override (jm_process_2 _eventObject _eventListenerInterface)
    (let ([_trackingEventListenerInterface JR.null])
      (let/ec jreturn
        (set! _trackingEventListenerInterface _eventListenerInterface)
        (JR.send _trackingEventListenerInterface jm_onMovement_1 _eventObject))))))
(define (TrackingEventHandler.jclassValue) TrackingEventHandler%)
(JR.registerType "TrackingEventHandler" TrackingEventHandler%)

(JR.registerClass! TrackingEventHandler% BasicEventHandler% #f)

(define TrackingEventHandler.jcell_instance 'jnone)
(define (TrackingEventHandler.jstatic_instance)
  (JR.clinitChain BasicEventHandler%)
  (when (eq? TrackingEventHandler.jcell_instance 'jnone) (set! TrackingEventHandler.jcell_instance (TrackingEventHandler.jnew_0)))
  TrackingEventHandler.jcell_instance)
(define (TrackingEventHandler.jsetstatic_instance value)
  (JR.clinitChain BasicEventHandler%) (set! TrackingEventHandler.jcell_instance value))

(define (TrackingEventHandler.jinit_0 this)
  (BasicEventHandler.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (TrackingEventHandler.jnew_0)
  (JR.clinitChain BasicEventHandler%)
  (define this (new TrackingEventHandler% [jclass "TrackingEventHandler"]))
  (TrackingEventHandler.jinit_0 this)
  this)

(define (TrackingEventHandler.jm_getInstance_0)
  (JR.clinitChain BasicEventHandler%)
    (let ()
      (let/ec jreturn
        (jreturn (TrackingEventHandler.jstatic_instance)))))



