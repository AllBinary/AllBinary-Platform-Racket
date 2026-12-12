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
;; package org.allbinary.game.layer.weapon

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableBehavior.rkt")
(lazy-require ["../../../../../org/allbinary/game/collision/CollidableHelperFactory.rkt" (CollidableHelperFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/collision/CollisionTypeFactory.rkt" (CollisionTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableBehavior.rkt"))

(define CollidableWeaponBehavior%
  (class CollidableDestroyableDamageableBehavior%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.weapon.CollidableWeaponBehavior")
    (field [f_collided #f])
    (field [f_collisionHelper JR.null])
    (define/public (jm_init_1 _sourceLayerInterface)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setCollided_1 #f)
        (JR.send (JR.get-field f_collisionHelper this) jm_setOwnerLayerInterface_1 _sourceLayerInterface))))
    (define/override (jm_isCollision_2 _ownerLayer _collisionLayer)
    (let ()
      (let/ec jreturn
        (when (JR.send (JR.get-field f_collisionHelper this) jm_isCollidable_1 _collisionLayer)
            (begin
            (when (not (eq? (vector-ref (JR.send _ownerLayer jm_getGroupInterface_0) 0) (vector-ref (JR.send _collisionLayer jm_getGroupInterface_0) 0)))
                (begin
                (jreturn (super jm_isCollision_2 _ownerLayer _collisionLayer))))))
        (jreturn #f))))
    (define/override (jm_collide_2 _ownerLayer _collisionLayer)
    (let ()
      (let/ec jreturn
        (super jm_collide_2 _ownerLayer _collisionLayer)
        (JR.set-field! f_collided this #t))))
    (define/override (jm_isCollisionInterface_2 _ownerLayer _collidableInterfaceCompositeInterface)
    (let ([_layerInterface JR.null])
      (let/ec jreturn
        (when (JR.send (JR.get-field f_collisionHelper this) jm_isCollidable_1 _collidableInterfaceCompositeInterface)
            (begin
            (set! _layerInterface _collidableInterfaceCompositeInterface)
            (when (not (eq? (vector-ref (JR.send _ownerLayer jm_getGroupInterface_0) 0) (vector-ref (JR.send _layerInterface jm_getGroupInterface_0) 0)))
                (begin
                (when (JR.send (JR.get-field f_layerCollisionUtil this) jm_isCollision_2 _ownerLayer _layerInterface)
                    (begin
                    (jreturn #t)))))))
        (jreturn #f))))
    (define/override (jm_collideInterface_2 _ownerLayer _collidableInterfaceCompositeInterface)
    (let ([_ownerDamageableInterface JR.null][_damageableInterface JR.null])
      (let/ec jreturn
        (set! _ownerDamageableInterface _ownerLayer)
        (set! _damageableInterface _collidableInterfaceCompositeInterface)
        (JR.send (JR.get-field f_damageUtil this) jm_process_2 _ownerDamageableInterface _damageableInterface)
        (JR.set-field! f_collided this #t))))
    (define/override (jm_getCollisionTypeWith_1 _layerInterface)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_COLLISION (CollisionTypeFactory.jm_getInstance_0))))))
    (define/public (jm_isCollided_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_collided this)))))
    (define/public (jm_setCollided_1 _collided)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_collided this _collided))))))
(define (CollidableWeaponBehavior.jclassValue) CollidableWeaponBehavior%)
(JR.registerType "CollidableWeaponBehavior" CollidableWeaponBehavior%)

(JR.registerClass! CollidableWeaponBehavior% CollidableDestroyableDamageableBehavior% #f)

(define CollidableWeaponBehavior.jcell_NULL_COLLIDABLE_WEAPON_BEHAVIOR 'jnone)
(define (CollidableWeaponBehavior.jstatic_NULL_COLLIDABLE_WEAPON_BEHAVIOR)
  (JR.clinitChain CollidableDestroyableDamageableBehavior%)
  (when (eq? CollidableWeaponBehavior.jcell_NULL_COLLIDABLE_WEAPON_BEHAVIOR 'jnone) (set! CollidableWeaponBehavior.jcell_NULL_COLLIDABLE_WEAPON_BEHAVIOR (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  CollidableWeaponBehavior.jcell_NULL_COLLIDABLE_WEAPON_BEHAVIOR)
(define (CollidableWeaponBehavior.jsetstatic_NULL_COLLIDABLE_WEAPON_BEHAVIOR value)
  (JR.clinitChain CollidableDestroyableDamageableBehavior%) (set! CollidableWeaponBehavior.jcell_NULL_COLLIDABLE_WEAPON_BEHAVIOR value))

(define (CollidableWeaponBehavior.jinit_1 this _collidable)
  (CollidableDestroyableDamageableBehavior.jinit_1 this _collidable)
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setCollided_1 #f)
        (JR.send this jm_setCollidable_1 #t)
        (JR.set-field! f_collisionHelper this (CollidableHelperFactory.jm_getInstance_0)))))
(define (CollidableWeaponBehavior.jnew_1 _collidable)
  (JR.clinitChain CollidableDestroyableDamageableBehavior%)
  (define this (new CollidableWeaponBehavior% [jclass "CollidableWeaponBehavior"]))
  (CollidableWeaponBehavior.jinit_1 this _collidable)
  this)

(define (CollidableWeaponBehavior.jm_getNullInstance_0)
  (JR.clinitChain CollidableDestroyableDamageableBehavior%)
    (let ()
      (let/ec jreturn
        (when (eq? (CollidableWeaponBehavior.jstatic_NULL_COLLIDABLE_WEAPON_BEHAVIOR) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! CollidableWeaponBehavior.jcell_NULL_COLLIDABLE_WEAPON_BEHAVIOR (CollidableWeaponBehavior.jnew_1 #f))))
        (jreturn (CollidableWeaponBehavior.jstatic_NULL_COLLIDABLE_WEAPON_BEHAVIOR)))))



