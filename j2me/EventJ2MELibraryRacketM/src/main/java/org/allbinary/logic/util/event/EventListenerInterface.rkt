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
;; package org.allbinary.logic.util.event

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define EventListenerInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.util.event.EventListenerInterface")
    (define/public (jm_onEvent_1 _eventObject)
      (raise (JR.newException "AbstractMethodError" "onEvent")))))
(define (EventListenerInterface.jclassValue) EventListenerInterface%)
(JR.registerType "EventListenerInterface" EventListenerInterface%)

(define (EventListenerInterface.jinit_0 this)
  (void))
(define (EventListenerInterface.jnew_0)
  (define this (new EventListenerInterface% [jclass "EventListenerInterface"]))
  (EventListenerInterface.jinit_0 this)
  this)



