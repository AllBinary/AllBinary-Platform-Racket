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
(lazy-require ["./CollidableDamageWeaponBehavior.rkt" (CollidableDamageWeaponBehavior.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "./WeaponLayer.rkt"))

(define DamageWeaponLayer%
  (class WeaponLayer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.weapon.DamageWeaponLayer")))
(define (DamageWeaponLayer.jclassValue) DamageWeaponLayer%)
(JR.registerType "DamageWeaponLayer" DamageWeaponLayer%)

(JR.registerClass! DamageWeaponLayer% WeaponLayer% #f)

(define (DamageWeaponLayer.jinit_11 this _name _remoteInfo _movement _animationInterface _destroyedAnimationInterface _rectangle _viewPosition _username _actorSessionId _id _multiPlayerType)
  (WeaponLayer.jinit_8 this _name _remoteInfo _multiPlayerType _movement _animationInterface _destroyedAnimationInterface _rectangle _viewPosition)
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setCollidableInferface_1 (CollidableDamageWeaponBehavior.jnew_1 #t)))))
(define (DamageWeaponLayer.jnew_11 _name _remoteInfo _movement _animationInterface _destroyedAnimationInterface _rectangle _viewPosition _username _actorSessionId _id _multiPlayerType)
  (JR.clinitChain WeaponLayer%)
  (define this (new DamageWeaponLayer% [jclass "DamageWeaponLayer"]))
  (DamageWeaponLayer.jinit_11 this _name _remoteInfo _movement _animationInterface _destroyedAnimationInterface _rectangle _viewPosition _username _actorSessionId _id _multiPlayerType)
  this)



