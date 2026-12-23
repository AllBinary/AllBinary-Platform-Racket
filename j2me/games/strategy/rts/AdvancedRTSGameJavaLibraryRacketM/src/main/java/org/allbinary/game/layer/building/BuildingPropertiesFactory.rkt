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
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/game/combat/damage/DamageFloaters.rkt" (DamageFloaters.jnew_0 DamageFloaters.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/combat/damage/PtsDamageFloaters.rkt" (PtsDamageFloaters.jnew_1)])
(lazy-require ["../../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/configuration/feature/GameFeatureFactory.rkt" (GameFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/graphics/hud/BasicHudFactory.rkt" (BasicHudFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/health/HealthBar.rkt" (HealthBar.jnew_4)])
(lazy-require ["../../../../../org/allbinary/game/health/HealthBarTwodAnimation.rkt" (HealthBarTwodAnimation.jnew_2)])
(lazy-require ["../../../../../org/allbinary/game/tracking/TrackingEvent.rkt" (TrackingEvent.jnew_1)])
(lazy-require ["../../../../../org/allbinary/graphics/paint/NullPaintable.rkt" (NullPaintable.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define BuildingPropertiesFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.building.BuildingPropertiesFactory")
    (field [f_damageFloatersPaintableInterface JR.null])
    (define/public (jm_getEfficiencyPerLevel_1 _buildingLayer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (+ (JR.idiv 10000 (JR.send _buildingLayer jm_getMaxLevel_0)) (JR.irem 10000 (JR.send _buildingLayer jm_getMaxLevel_0))))))))
    (define/public (jm_getDamageFloaters_1 _buildingLayer)
    (let ([_damageFloaters JR.null])
      (let/ec jreturn
        (set! _damageFloaters (DamageFloaters.jm_getInstance_0))
        (if (JR.send (Features.jm_getInstance_0) jm_isFeature_1 (JR.get-field f_DAMAGE_FLOATERS (GameFeatureFactory.jm_getInstance_0)))
            (begin
            (set! _damageFloaters (PtsDamageFloaters.jnew_1 _buildingLayer))
            (JR.set-field! f_damageFloatersPaintableInterface this _damageFloaters))
            (begin
            (set! _damageFloaters (DamageFloaters.jnew_0))))
        (jreturn _damageFloaters))))
    (define/public (jm_getHealthBar_1 _buildingLayer)
    (let ([_healthBar JR.null])
      (let/ec jreturn
        (set! _healthBar (NullPaintable.jm_getInstance_0))
        (when (JR.send (Features.jm_getInstance_0) jm_isFeature_1 (JR.get-field f_HEALTH_BARS (GameFeatureFactory.jm_getInstance_0)))
            (begin
            (set! _healthBar (HealthBar.jnew_4 _buildingLayer (JR.send _buildingLayer jm_getHealthInterface_0) (HealthBarTwodAnimation.jnew_2 _buildingLayer (JR.get-field f_BOTTOMLEFT (BasicHudFactory.jm_getInstance_0))) (JR.i32 (- 1))))))
        (jreturn _healthBar))))
    (define/public (jm_getHashtable_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0)))))
    (define/public (jm_getTrackingEvent_1 _buildingLayer)
    (let ()
      (let/ec jreturn
        (jreturn (TrackingEvent.jnew_1 _buildingLayer)))))))
(define (BuildingPropertiesFactory.jclassValue) BuildingPropertiesFactory%)
(JR.registerType "BuildingPropertiesFactory" BuildingPropertiesFactory%)

(define BuildingPropertiesFactory.jcell_instance 'jnone)
(define (BuildingPropertiesFactory.jstatic_instance)
  (when (eq? BuildingPropertiesFactory.jcell_instance 'jnone) (set! BuildingPropertiesFactory.jcell_instance (BuildingPropertiesFactory.jnew_0)))
  BuildingPropertiesFactory.jcell_instance)
(define (BuildingPropertiesFactory.jsetstatic_instance value) (set! BuildingPropertiesFactory.jcell_instance value))

(define (BuildingPropertiesFactory.jinit_0 this)
    (set-field! f_damageFloatersPaintableInterface this (NullPaintable.jm_getInstance_0))
  (void))
(define (BuildingPropertiesFactory.jnew_0)
  (define this (new BuildingPropertiesFactory% [jclass "BuildingPropertiesFactory"]))
  (BuildingPropertiesFactory.jinit_0 this)
  this)

(define (BuildingPropertiesFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (BuildingPropertiesFactory.jstatic_instance)))))



