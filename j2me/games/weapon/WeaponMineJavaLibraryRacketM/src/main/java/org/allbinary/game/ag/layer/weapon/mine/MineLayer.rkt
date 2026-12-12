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
;; package org.allbinary.game.ag.layer.weapon.mine

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../org/allbinary/game/layer/weapon/SimpleWeaponLayer.rkt")
(lazy-require ["../../../../../../../org/allbinary/ag/weapon/media/audio/DropWeaponSound.rkt" (DropWeaponSound.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.rkt" (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/game/multiplayer/layer/RemoteInfo.rkt" (RemoteInfo.jstatic_REMOTE_INFO)])
(lazy-require ["../../../../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/graphics/Rectangle.rkt" (Rectangle.jnew_3)])
(lazy-require ["../../../../../../../org/allbinary/media/audio/SecondaryPlayerQueueFactory.rkt" (SecondaryPlayerQueueFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/physics/movement/NoMovementFactory.rkt" (NoMovementFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/view/event/ViewPositionEventHandler.rkt" (ViewPositionEventHandler.jm_getInstance_0)])
(lazy-require ["./MineWeaponResources.rkt" (MineWeaponResources.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/game/layer/weapon/SimpleWeaponLayer.rkt"))

(define MineLayer%
  (class SimpleWeaponLayer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.layer.weapon.mine.MineLayer")
    (field [f_viewPositionEventHandler JR.null])
    (define/override (jm_initXYZ_3 _x _y _z)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setPosition_3 (JR.i32 (+ _x 5)) (JR.i32 (+ _y 5)) _z)
        (JR.send (JR.get-field f_viewPositionEventHandler this) jm_addListener_1 this)
        (JR.send (SecondaryPlayerQueueFactory.jm_getInstance_0) jm_add_1 (DropWeaponSound.jm_getInstance_0)))))
    (define/override (jm_damage_2 _damage _damageType)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_totalDamage this (JR.i32 (+ (JR.send this jm_getInitDamage_0) 1))))))
    (define/override (jm_getDamage_1 _damageType)
    (let ()
      (let/ec jreturn
        (super jm_getDamage_1 _damageType)
        (jreturn (JR.send this jm_getInitDamage_0)))))
    (define/override (jm_setDestroyed_1 _destroyed)
    (let ()
      (let/ec jreturn
        (super jm_setDestroyed_1 _destroyed)
        (when (JR.send this jm_isDestroyed_0)
            (begin
            (JR.send (JR.get-field f_viewPositionEventHandler this) jm_removeListener_1 this))))))))
(define (MineLayer.jclassValue) MineLayer%)
(JR.registerType "MineLayer" MineLayer%)

(JR.registerClass! MineLayer% SimpleWeaponLayer% #f)

(define MineLayer.jcell_NAME 'jnone)
(define (MineLayer.jstatic_NAME)
  (JR.clinitChain SimpleWeaponLayer%)
  (when (eq? MineLayer.jcell_NAME 'jnone) (set! MineLayer.jcell_NAME "MineLayer"))
  MineLayer.jcell_NAME)
(define (MineLayer.jsetstatic_NAME value)
  (JR.clinitChain SimpleWeaponLayer%) (set! MineLayer.jcell_NAME value))

(define (MineLayer.jinit_1 this _viewPosition)
  (SimpleWeaponLayer.jinit_8 this (MineLayer.jstatic_NAME) (RemoteInfo.jstatic_REMOTE_INFO) (JR.i32 (- 1)) (JR.send (NoMovementFactory.jm_getInstance_0) jm_getMovmentInstance_0) (JR.send (JR.send (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) jm_get_1 (JR.get-field f_RESOURCE (MineWeaponResources.jm_getInstance_0))) jm_getInstance_1 0) (SimpleWeaponLayer.jm_createDestroyed_0) (Rectangle.jnew_3 (JR.get-field f_ZERO_ZERO (PointFactory.jm_getInstance_0)) 10 10) _viewPosition)
    (JR.set-field! f_viewPositionEventHandler this (ViewPositionEventHandler.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (MineLayer.jnew_1 _viewPosition)
  (JR.clinitChain SimpleWeaponLayer%)
  (define this (new MineLayer% [jclass "MineLayer"]))
  (MineLayer.jinit_1 this _viewPosition)
  this)



