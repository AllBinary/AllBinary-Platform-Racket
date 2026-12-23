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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableBehavior.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/ForcedLogUtil.rkt" (ForcedLogUtil.jm_log_2)])
(lazy-require ["../../../../org/allbinary/game/collision/CollisionTypeFactory.rkt" (CollisionTypeFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableBehavior.rkt"))

(define CollidableVehicleBehavior%
  (class CollidableDestroyableDamageableBehavior%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.CollidableVehicleBehavior")
    (field [f_totalImpactVelocity 0])
    (field [f_halfImpactVelocityX 0])
    (field [f_halfImpactVelocityY 0])
    (define/override (jm_collide_2 _ownerLayer _collidableInterfaceCompositeInterface)
    (let ([_collisionTypeFactory JR.null][_collisionType JR.null][_collidableDestroyableDamageableLayer JR.null])
      (let/ec jreturn
        (set! _collisionTypeFactory (CollisionTypeFactory.jm_getInstance_0))
        (set! _collisionType (JR.send (JR.send _collidableInterfaceCompositeInterface jm_getCollidableInferface_0) jm_getCollisionTypeWith_1 _ownerLayer))
        (if (eq? _collisionType (JR.get-field f_PICKUP _collisionTypeFactory))
            (begin
            (set! _collidableDestroyableDamageableLayer _ownerLayer)
            (JR.send (JR.send _collidableDestroyableDamageableLayer jm_getPickupBehavior_0) jm_doPickupLayer_1 _collidableInterfaceCompositeInterface))
            (if (eq? _collisionType (JR.get-field f_COLLISION _collisionTypeFactory))
            (begin
            (super jm_collide_2 _ownerLayer _collidableInterfaceCompositeInterface))
            (begin
            (JR.send this jm_collideVehicle_2 _ownerLayer _collidableInterfaceCompositeInterface)))))))
    (define/override (jm_collideInterface_2 _ownerLayer _collidableInterfaceCompositeInterface)
    (let ()
      (let/ec jreturn
        (ForcedLogUtil.jm_log_2 "Don't Use Interface Version It Is Slower" this))))
    (define/public (jm_collideVehicle_2 _ownerLayer _vehiclePropertiesCompositeInterface)
    (let ([_ownerVehicleLayerInterface JR.null][_ownerVehicleProperties JR.null][_vehicleProperties JR.null][_impactVelocityX JR.null][_impactVelocityY JR.null])
      (let/ec jreturn
        (set! _ownerVehicleLayerInterface _ownerLayer)
        (set! _ownerVehicleProperties (JR.send _ownerVehicleLayerInterface jm_getVehicleProperties_0))
        (set! _vehicleProperties (JR.send _vehiclePropertiesCompositeInterface jm_getVehicleProperties_0))
        (set! _impactVelocityX (JR.i32 (- (JR.send (JR.send (JR.send _ownerVehicleProperties jm_getVelocityProperties_0) jm_getVelocityXBasicDecimalP_0) jm_getUnscaled_0) (JR.send (JR.send (JR.send _vehicleProperties jm_getVelocityProperties_0) jm_getVelocityXBasicDecimalP_0) jm_getUnscaled_0))))
        (set! _impactVelocityY (JR.i32 (- (JR.send (JR.send (JR.send _ownerVehicleProperties jm_getVelocityProperties_0) jm_getVelocityYBasicDecimalP_0) jm_getUnscaled_0) (JR.send (JR.send (JR.send _vehicleProperties jm_getVelocityProperties_0) jm_getVelocityYBasicDecimalP_0) jm_getUnscaled_0))))
        (if (not (= _impactVelocityX 0))
            (begin
            (JR.set-field! f_halfImpactVelocityX this (arithmetic-shift _impactVelocityX (- (bitwise-and 1 63))))
            (JR.send (JR.send (JR.send _ownerVehicleProperties jm_getVelocityProperties_0) jm_getVelocityXBasicDecimalP_0) jm_addlong_1 (JR.get-field f_halfImpactVelocityX this))
            (JR.send (JR.send (JR.send _vehicleProperties jm_getVelocityProperties_0) jm_getVelocityXBasicDecimalP_0) jm_addlong_1 (JR.get-field f_halfImpactVelocityX this)))
            (begin
            (void)))
        (if (not (= _impactVelocityY 0))
            (begin
            (JR.set-field! f_halfImpactVelocityY this (arithmetic-shift _impactVelocityY (- (bitwise-and 1 63))))
            (JR.send (JR.send (JR.send _ownerVehicleProperties jm_getVelocityProperties_0) jm_getVelocityYBasicDecimalP_0) jm_addlong_1 (JR.get-field f_halfImpactVelocityY this))
            (JR.send (JR.send (JR.send _vehicleProperties jm_getVelocityProperties_0) jm_getVelocityXBasicDecimalP_0) jm_addlong_1 (JR.get-field f_halfImpactVelocityY this)))
            (begin
            (void)))
        (JR.send this jm_collideFriction_1 _ownerVehicleLayerInterface)
        (JR.send this jm_collideFriction_1 _vehiclePropertiesCompositeInterface)
        (JR.set-field! f_totalImpactVelocity this (JR.i64 (+ _impactVelocityX _impactVelocityY))))))
    (define/public (jm_collideFriction_1 _vehiclePropertiesCompositeInterface)
    (let ([_vehicleFrictionProperties JR.null])
      (let/ec jreturn
        (set! _vehicleFrictionProperties (JR.send (JR.send _vehiclePropertiesCompositeInterface jm_getVehicleProperties_0) jm_getVehicleFrictionProperties_0))
        (JR.send (JR.send (JR.send _vehiclePropertiesCompositeInterface jm_getVehicleProperties_0) jm_getVehicleFrictionProperties_0) jm_friction_2 (JR.send (JR.send _vehiclePropertiesCompositeInterface jm_getVehicleProperties_0) jm_getVelocityProperties_0) (JR.send _vehicleFrictionProperties jm_getCrashFrictionNominator_0)))))))
(define (CollidableVehicleBehavior.jclassValue) CollidableVehicleBehavior%)
(JR.registerType "CollidableVehicleBehavior" CollidableVehicleBehavior%)

(JR.registerClass! CollidableVehicleBehavior% CollidableDestroyableDamageableBehavior% #f)

(define (CollidableVehicleBehavior.jinit_1 this _collidable)
  (CollidableDestroyableDamageableBehavior.jinit_1 this _collidable)
    (set-field! f_totalImpactVelocity this 0)
    
    
    (let ()
      (let/ec jreturn
        (void))))
(define (CollidableVehicleBehavior.jnew_1 _collidable)
  (JR.clinitChain CollidableDestroyableDamageableBehavior%)
  (define this (new CollidableVehicleBehavior% [jclass "CollidableVehicleBehavior"]))
  (CollidableVehicleBehavior.jinit_1 this _collidable)
  this)



