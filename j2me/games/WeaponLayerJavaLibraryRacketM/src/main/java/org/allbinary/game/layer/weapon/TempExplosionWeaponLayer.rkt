#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer.weapon

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./SimpleWeaponLayer.rkt")
(lazy-require ["../../../../../org/allbinary/game/combat/weapon/WeaponProperties.rkt" (WeaponProperties.jnew_5)])
(lazy-require ["../../../../../org/allbinary/game/multiplayer/layer/RemoteInfo.rkt" (RemoteInfo.jstatic_REMOTE_INFO)])
(lazy-require ["../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory.rkt" (GameTickTimeDelayHelperFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "./SimpleWeaponLayer.rkt"))

(define TempExplosionWeaponLayer%
  (class SimpleWeaponLayer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.weapon.TempExplosionWeaponLayer")
    (field [f_timeDelayHelper JR.null])
    (define/override (jm_processTick_1 _allBinaryLayerManager)
    (let ()
      (let/ec jreturn
        (when (JR.send (JR.get-field f_timeDelayHelper this) jm_isTime_1 (JR.get-field f_startTime (GameTickTimeDelayHelperFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.send this jm_getCollidableInferface_0) jm_collide_2 this this)
            (JR.set-field! f_totalDamage this (JR.i32 (+ (JR.send this jm_getInitDamage_0) 1)))))
        (super jm_processTick_1 _allBinaryLayerManager))))))
(define (TempExplosionWeaponLayer.jclassValue) TempExplosionWeaponLayer%)
(JR.registerType "TempExplosionWeaponLayer" TempExplosionWeaponLayer%)

(JR.registerClass! TempExplosionWeaponLayer% SimpleWeaponLayer% #f)

(define (TempExplosionWeaponLayer.jinit_6 this _name _movement _animationInterface _rectangle _viewPosition _timeDelay)
  (SimpleWeaponLayer.jinit_8 this _name (RemoteInfo.jstatic_REMOTE_INFO) (JR.i32 (- 1)) _movement _animationInterface (SimpleWeaponLayer.jm_createDestroyed_0) _rectangle _viewPosition)
    (set-field! f_weaponProperties this (WeaponProperties.jnew_5 (JR.i64 (- 1)) (JR.i64 (- 1)) 0 1000 (JR.castIntegral 'SHORT 0)))
    (set-field! f_timeDelayHelper this (TimeDelayHelper.jnew_1 0))
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_delay (JR.get-field f_timeDelayHelper this) _timeDelay))))
(define (TempExplosionWeaponLayer.jnew_6 _name _movement _animationInterface _rectangle _viewPosition _timeDelay)
  (JR.clinitChain SimpleWeaponLayer%)
  (define this (new TempExplosionWeaponLayer% [jclass "TempExplosionWeaponLayer"]))
  (TempExplosionWeaponLayer.jinit_6 this _name _movement _animationInterface _rectangle _viewPosition _timeDelay)
  this)



