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
;; package org.allbinary.game.layer.pickup

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer.rkt"
  "./PickedUpLayerInterface.rkt"
  "./PickupableInterface.rkt")
(lazy-require ["../../../../../org/allbinary/animation/NullAnimationFactory.rkt" (NullAnimationFactory.jm_getFactoryInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/collision/CollidableAlwaysPickupNeverCollideBehaviorFactory.rkt" (CollidableAlwaysPickupNeverCollideBehaviorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/combat/destroy/DestroyedLayerProcessor.rkt" (DestroyedLayerProcessor.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/identification/BasicGroupFactory.rkt" (BasicGroupFactory.jm_getInstance_0)])
(lazy-require ["./CountedPickedUpLayerInterfaceFactory.rkt" (CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer.rkt"))
(provide (all-from-out "./PickedUpLayerInterface.rkt"))
(provide (all-from-out "./PickupableInterface.rkt"))

(define PickupLayer%
  (class MultiPlayerGameLayer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.pickup.PickupLayer")
    (field [f_pickedUpLayerInterfaceFactoryInterface JR.null])
    (field [f_destroyed #f])
    (field [f_animationInterface JR.null])
    (define/public (jm_init_2 _pickedUpLayerInterfaceFactoryInterface _animationInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_pickedUpLayerInterfaceFactoryInterface this _pickedUpLayerInterfaceFactoryInterface)
        (JR.set-field! f_animationInterface this _animationInterface)
        (JR.send this jm_setDestroyed_1 #f))))
    (define/public (jm_initXYZ_3 _x _y _z)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setPosition_3 _x _y _z))))
    (define/override (jm_paint_1 _graphics)
    (let ([_viewPosition JR.null][_viewX JR.null][_viewY JR.null])
      (let/ec jreturn
        (set! _viewPosition (JR.send this jm_getViewPosition_0))
        (set! _viewX (JR.send _viewPosition jm_getX_0))
        (set! _viewY (JR.send _viewPosition jm_getY_0))
        (JR.send (JR.get-field f_animationInterface this) jm_paintXY_3 _graphics _viewX _viewY))))
    (define/override (jm_paintThreed_1 _graphics)
    (let ([_viewPosition JR.null][_viewX JR.null][_viewY JR.null])
      (let/ec jreturn
        (set! _viewPosition (JR.send this jm_getViewPosition_0))
        (set! _viewX (JR.send _viewPosition jm_getX_0))
        (set! _viewY (JR.send _viewPosition jm_getY_0))
        (JR.send (JR.get-field f_animationInterface this) jm_paintThreedXYZ_4 _graphics _viewX _viewY 3))))
    (define/public (jm_getPickedUpLayerInterfaceFactoryInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_pickedUpLayerInterfaceFactoryInterface this)))))
    (define/public (jm_setPickedUp_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setDestroyed_1 #t))))
    (define/override (jm_isDestroyed_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_destroyed this)))))
    (define/public (jm_setDestroyed_1 _destroyed)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_destroyed this _destroyed)
        (when (JR.send this jm_isDestroyed_0)
            (begin
            (JR.send (DestroyedLayerProcessor.jm_getInstance_0) jm_add_1 this))))))
    (define/override (jm_damage_2 _damage _damageType)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_getDamage_1 _damageType)
    (let ()
      (let/ec jreturn
        (jreturn 0))))
    (define/override (jm_set_1 _gl)
    (let ([_openGLSurfaceChangedInterface JR.null])
      (let/ec jreturn
        (set! _openGLSurfaceChangedInterface (JR.get-field f_animationInterface this))
        (JR.send _openGLSurfaceChangedInterface jm_set_1 _gl))))))
(define (PickupLayer.jclassValue) PickupLayer%)
(JR.registerType "PickupLayer" PickupLayer%)

(JR.registerClass! PickupLayer% MultiPlayerGameLayer% #f)

(define (PickupLayer.jinit_7 this _name _remoteInfo _total _pickedUpLayerInterfaceFactoryInterface _animationInterface _rectangle _viewPosition)
  (MultiPlayerGameLayer.jinit_5 this _remoteInfo (JR.get-field f_NONE_ARRAY (BasicGroupFactory.jm_getInstance_0)) _name _rectangle _viewPosition)
    (JR.set-field! f_pickedUpLayerInterfaceFactoryInterface this (CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY))
    
    (JR.set-field! f_animationInterface this (JR.send (NullAnimationFactory.jm_getFactoryInstance_0) jm_getInstance_1 0))
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setCollidableInferface_1 (JR.send (CollidableAlwaysPickupNeverCollideBehaviorFactory.jm_getInstance_0) jm_createBehavior_0))
        (JR.send this jm_setLayerWidth_1 10)
        (JR.send this jm_setLayerHeight_1 10)
        (JR.send this jm_init_2 _pickedUpLayerInterfaceFactoryInterface _animationInterface))))
(define (PickupLayer.jnew_7 _name _remoteInfo _total _pickedUpLayerInterfaceFactoryInterface _animationInterface _rectangle _viewPosition)
  (JR.clinitChain MultiPlayerGameLayer%)
  (define this (new PickupLayer% [jclass "PickupLayer"]))
  (PickupLayer.jinit_7 this _name _remoteInfo _total _pickedUpLayerInterfaceFactoryInterface _animationInterface _rectangle _viewPosition)
  this)



