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
  "../../../../../../org/allbinary/logic/util/event/EventListenerInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/event/EventListenerInterface.rkt"))

(define BuildingEventListenerInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.building.event.BuildingEventListenerInterface")
    (define/public (jm_onBuildingEvent_1 _event)
      (raise (JR.newException "AbstractMethodError" "onBuildingEvent")))))
(define (BuildingEventListenerInterface.jclassValue) BuildingEventListenerInterface%)
(JR.registerType "BuildingEventListenerInterface" BuildingEventListenerInterface%)

(define (BuildingEventListenerInterface.jinit_0 this)
  (void))
(define (BuildingEventListenerInterface.jnew_0)
  (define this (new BuildingEventListenerInterface% [jclass "BuildingEventListenerInterface"]))
  (BuildingEventListenerInterface.jinit_0 this)
  this)



