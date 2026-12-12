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
  "./WeaponLayer.rkt")
(lazy-require ["../../../../../org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.rkt" (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/animation/NullIndexedAnimationFactory.rkt" (NullIndexedAnimationFactory.jm_getFactoryInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/combat/damage/ExplosionResources.rkt" (ExplosionResources.jm_getInstance_0)])
(lazy-require ["./CollidableWeaponBehavior.rkt" (CollidableWeaponBehavior.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "./WeaponLayer.rkt"))

(define SimpleWeaponLayer%
  (class WeaponLayer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.weapon.SimpleWeaponLayer")))
(define (SimpleWeaponLayer.jclassValue) SimpleWeaponLayer%)
(JR.registerType "SimpleWeaponLayer" SimpleWeaponLayer%)

(JR.registerClass! SimpleWeaponLayer% WeaponLayer% #f)

(define (SimpleWeaponLayer.jinit_8 this _name _remoteInfo _multiPlayerType _movement _animationInterface _destroyedAnimationInterface _rectangle _viewPosition)
  (WeaponLayer.jinit_8 this _name _remoteInfo _multiPlayerType _movement _animationInterface _destroyedAnimationInterface _rectangle _viewPosition)
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setCollidableInferface_1 (CollidableWeaponBehavior.jnew_1 #t)))))
(define (SimpleWeaponLayer.jnew_8 _name _remoteInfo _multiPlayerType _movement _animationInterface _destroyedAnimationInterface _rectangle _viewPosition)
  (JR.clinitChain WeaponLayer%)
  (define this (new SimpleWeaponLayer% [jclass "SimpleWeaponLayer"]))
  (SimpleWeaponLayer.jinit_8 this _name _remoteInfo _multiPlayerType _movement _animationInterface _destroyedAnimationInterface _rectangle _viewPosition)
  this)

(define (SimpleWeaponLayer.jm_createDestroyed_0)
  (JR.clinitChain WeaponLayer%)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.send (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) jm_getProcedural_1 (JR.get-field f_THIRD_EXPLOSION_RESOURCE (ExplosionResources.jm_getInstance_0))) jm_getInstanceAnimation_1 (JR.send (NullIndexedAnimationFactory.jm_getFactoryInstance_0) jm_getInstance_1 0))))))



