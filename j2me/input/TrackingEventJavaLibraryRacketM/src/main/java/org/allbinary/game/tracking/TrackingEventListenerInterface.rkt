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
  "../../../../org/allbinary/logic/util/event/EventListenerInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/logic/util/event/EventListenerInterface.rkt"))

(define TrackingEventListenerInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.tracking.TrackingEventListenerInterface")
    (define/public (jm_onMovement_1 _trackingEvent)
      (raise (JR.newException "AbstractMethodError" "onMovement")))))
(define (TrackingEventListenerInterface.jclassValue) TrackingEventListenerInterface%)
(JR.registerType "TrackingEventListenerInterface" TrackingEventListenerInterface%)

(define (TrackingEventListenerInterface.jinit_0 this)
  (void))
(define (TrackingEventListenerInterface.jnew_0)
  (define this (new TrackingEventListenerInterface% [jclass "TrackingEventListenerInterface"]))
  (TrackingEventListenerInterface.jinit_0 this)
  this)



