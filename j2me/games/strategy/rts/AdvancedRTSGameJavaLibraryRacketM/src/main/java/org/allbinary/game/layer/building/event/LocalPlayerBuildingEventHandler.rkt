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
;; package org.allbinary.game.layer.building.event

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt"))

(define LocalPlayerBuildingEventHandler%
  (class BasicEventHandler%
    (super-new)
    (define/override (jm_process_2 _eventObject _eventListenerInterface)
    (let ([_buildingEventListenerInterface JR.null])
      (let/ec jreturn
        (set! _buildingEventListenerInterface _eventListenerInterface)
        (send _buildingEventListenerInterface jm_onBuildingEvent_1 _eventObject))))))
(define (LocalPlayerBuildingEventHandler.jclassValue) LocalPlayerBuildingEventHandler%)

(define LocalPlayerBuildingEventHandler.jcell_eventHandler 'jnone)
(define (LocalPlayerBuildingEventHandler.jstatic_eventHandler)
  (when (eq? LocalPlayerBuildingEventHandler.jcell_eventHandler 'jnone) (set! LocalPlayerBuildingEventHandler.jcell_eventHandler (LocalPlayerBuildingEventHandler.jnew_0)))
  LocalPlayerBuildingEventHandler.jcell_eventHandler)
(define (LocalPlayerBuildingEventHandler.jsetstatic_eventHandler value) (set! LocalPlayerBuildingEventHandler.jcell_eventHandler value))

(define (LocalPlayerBuildingEventHandler.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (LocalPlayerBuildingEventHandler.jnew_0)
  (define this (new LocalPlayerBuildingEventHandler% [jclass "LocalPlayerBuildingEventHandler"]))
  (LocalPlayerBuildingEventHandler.jinit_0 this)
  this)

(define (LocalPlayerBuildingEventHandler.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (LocalPlayerBuildingEventHandler.jstatic_eventHandler)))))



