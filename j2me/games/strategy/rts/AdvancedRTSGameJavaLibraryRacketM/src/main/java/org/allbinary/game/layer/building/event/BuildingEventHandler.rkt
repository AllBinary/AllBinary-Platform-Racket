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
;; package org.allbinary.game.layer.building.event

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt"))

(define BuildingEventHandler%
  (class BasicEventHandler%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.building.event.BuildingEventHandler")
    (define/override (jm_process_2 _eventObject _eventListenerInterface)
    (let ([_buildingEventListenerInterface JR.null])
      (let/ec jreturn
        (set! _buildingEventListenerInterface _eventListenerInterface)
        (JR.send _buildingEventListenerInterface jm_onBuildingEvent_1 _eventObject))))))
(define (BuildingEventHandler.jclassValue) BuildingEventHandler%)
(JR.registerType "BuildingEventHandler" BuildingEventHandler%)

(JR.registerClass! BuildingEventHandler% BasicEventHandler% #f)

(define BuildingEventHandler.jcell_eventHandler 'jnone)
(define (BuildingEventHandler.jstatic_eventHandler)
  (JR.clinitChain BasicEventHandler%)
  (when (eq? BuildingEventHandler.jcell_eventHandler 'jnone) (set! BuildingEventHandler.jcell_eventHandler (BuildingEventHandler.jnew_0)))
  BuildingEventHandler.jcell_eventHandler)
(define (BuildingEventHandler.jsetstatic_eventHandler value)
  (JR.clinitChain BasicEventHandler%) (set! BuildingEventHandler.jcell_eventHandler value))

(define (BuildingEventHandler.jinit_0 this)
  (BasicEventHandler.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (BuildingEventHandler.jnew_0)
  (JR.clinitChain BasicEventHandler%)
  (define this (new BuildingEventHandler% [jclass "BuildingEventHandler"]))
  (BuildingEventHandler.jinit_0 this)
  this)

(define (BuildingEventHandler.jm_getInstance_0)
  (JR.clinitChain BasicEventHandler%)
    (let ()
      (let/ec jreturn
        (jreturn (BuildingEventHandler.jstatic_eventHandler)))))



