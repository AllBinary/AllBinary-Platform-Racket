#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
;; package org.allbinary.game.layer.building

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./BuildingPropertiesFactory.rkt")
(lazy-require ["../../../../../org/allbinary/game/combat/damage/DamageFloaters.rkt" (DamageFloaters.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/tracking/TrackingEvent.rkt" (TrackingEvent.jnew_1)])
(lazy-require ["../../../../../org/allbinary/game/tracking/TrackingEventHandler.rkt" (TrackingEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/paint/NullPaintable.rkt" (NullPaintable.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./BuildingPropertiesFactory.rkt"))

(define SimulatedBuildingPropertiesFactory%
  (class BuildingPropertiesFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.building.SimulatedBuildingPropertiesFactory")
    (define/override (jm_getEfficiencyPerLevel_1 _buildingLayer)
    (let ()
      (let/ec jreturn
        (jreturn 0))))
    (define/override (jm_getDamageFloaters_1 _buildingLayer)
    (let ([_damageFloaters JR.null])
      (let/ec jreturn
        (set! _damageFloaters (DamageFloaters.jm_getInstance_0))
        (JR.set-field! f_damageFloatersPaintableInterface this _damageFloaters)
        (jreturn _damageFloaters))))
    (define/override (jm_getHealthBar_1 _buildingLayer)
    (let ()
      (let/ec jreturn
        (jreturn (NullPaintable.jm_getInstance_0)))))
    (define/override (jm_getHashtable_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_NULL_TABLE (StdUtil.jm_getInstance_0))))))
    (define/override (jm_getTrackingEvent_1 _buildingLayer)
    (let ()
      (let/ec jreturn
        (jreturn (TrackingEvent.jnew_1 (TrackingEventHandler.jm_getInstance_0))))))))
(define (SimulatedBuildingPropertiesFactory.jclassValue) SimulatedBuildingPropertiesFactory%)
(JR.registerType "SimulatedBuildingPropertiesFactory" SimulatedBuildingPropertiesFactory%)

(JR.registerClass! SimulatedBuildingPropertiesFactory% BuildingPropertiesFactory% #f)

(define SimulatedBuildingPropertiesFactory.jcell_instanceC 'jnone)
(define (SimulatedBuildingPropertiesFactory.jstatic_instanceC)
  (JR.clinitChain BuildingPropertiesFactory%)
  (when (eq? SimulatedBuildingPropertiesFactory.jcell_instanceC 'jnone) (set! SimulatedBuildingPropertiesFactory.jcell_instanceC (SimulatedBuildingPropertiesFactory.jnew_0)))
  SimulatedBuildingPropertiesFactory.jcell_instanceC)
(define (SimulatedBuildingPropertiesFactory.jsetstatic_instanceC value)
  (JR.clinitChain BuildingPropertiesFactory%) (set! SimulatedBuildingPropertiesFactory.jcell_instanceC value))

(define (SimulatedBuildingPropertiesFactory.jinit_0 this)
  (BuildingPropertiesFactory.jinit_0 this)
  (void))
(define (SimulatedBuildingPropertiesFactory.jnew_0)
  (JR.clinitChain BuildingPropertiesFactory%)
  (define this (new SimulatedBuildingPropertiesFactory% [jclass "SimulatedBuildingPropertiesFactory"]))
  (SimulatedBuildingPropertiesFactory.jinit_0 this)
  this)

(define (SimulatedBuildingPropertiesFactory.jm_getInstance_0)
  (JR.clinitChain BuildingPropertiesFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (SimulatedBuildingPropertiesFactory.jstatic_instanceC)))))



