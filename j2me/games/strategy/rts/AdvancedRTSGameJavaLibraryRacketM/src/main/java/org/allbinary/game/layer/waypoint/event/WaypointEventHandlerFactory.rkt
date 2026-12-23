#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2006 AllBinary 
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
;; package org.allbinary.game.layer.waypoint.event

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["./WaypointEventHandler.rkt" (WaypointEventHandler.jnew_0)])
(provide (all-defined-out))

(define WaypointEventHandlerFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.waypoint.event.WaypointEventHandlerFactory")))
(define (WaypointEventHandlerFactory.jclassValue) WaypointEventHandlerFactory%)
(JR.registerType "WaypointEventHandlerFactory" WaypointEventHandlerFactory%)

(define WaypointEventHandlerFactory.jcell_eventHandlerArray 'jnone)
(define (WaypointEventHandlerFactory.jstatic_eventHandlerArray)
  (when (eq? WaypointEventHandlerFactory.jcell_eventHandlerArray 'jnone) (set! WaypointEventHandlerFactory.jcell_eventHandlerArray (vector (WaypointEventHandler.jnew_0) (WaypointEventHandler.jnew_0) (WaypointEventHandler.jnew_0) (WaypointEventHandler.jnew_0) (WaypointEventHandler.jnew_0) (WaypointEventHandler.jnew_0) (WaypointEventHandler.jnew_0) (WaypointEventHandler.jnew_0) (WaypointEventHandler.jnew_0) (WaypointEventHandler.jnew_0))))
  WaypointEventHandlerFactory.jcell_eventHandlerArray)
(define (WaypointEventHandlerFactory.jsetstatic_eventHandlerArray value) (set! WaypointEventHandlerFactory.jcell_eventHandlerArray value))

(define (WaypointEventHandlerFactory.jinit_0 this)
  (void))
(define (WaypointEventHandlerFactory.jnew_0)
  (define this (new WaypointEventHandlerFactory% [jclass "WaypointEventHandlerFactory"]))
  (WaypointEventHandlerFactory.jinit_0 this)
  this)

(define (WaypointEventHandlerFactory.jm_getInstance_1 _groupInterface)
    (let ([_groupId JR.null])
      (let/ec jreturn
        (set! _groupId (JR.castIntegral 'INT (JR.send _groupInterface jm_getGroupId_0)))
        (jreturn (vector-ref (WaypointEventHandlerFactory.jstatic_eventHandlerArray) _groupId)))))

(define (WaypointEventHandlerFactory.jm_removeAll_0)
    (let ([_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.i32 (- (JR.length (WaypointEventHandlerFactory.jstatic_eventHandlerArray)) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (JR.send (vector-ref (WaypointEventHandlerFactory.jstatic_eventHandlerArray) _index) jm_removeAllListeners_0))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))



