#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2002 AllBinary 
;;  
;; By agreeing to this license you and any business entity you represent are 
;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;  
;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;  
;; Created By: Travis Berthelot  
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer.waypoint.event

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt"))

(define WaypointEventHandler%
  (class BasicEventHandler%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.waypoint.event.WaypointEventHandler")
    (define/override (jm_process_2 _eventObject _eventListenerInterface)
    (let ([_waypointEventListenerInterface JR.null])
      (let/ec jreturn
        (set! _waypointEventListenerInterface _eventListenerInterface)
        (JR.send _waypointEventListenerInterface jm_onWaypointEvent_1 _eventObject))))))
(define (WaypointEventHandler.jclassValue) WaypointEventHandler%)
(JR.registerType "WaypointEventHandler" WaypointEventHandler%)

(JR.registerClass! WaypointEventHandler% BasicEventHandler% #f)

(define (WaypointEventHandler.jinit_0 this)
  (BasicEventHandler.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (WaypointEventHandler.jnew_0)
  (JR.clinitChain BasicEventHandler%)
  (define this (new WaypointEventHandler% [jclass "WaypointEventHandler"]))
  (WaypointEventHandler.jinit_0 this)
  this)



