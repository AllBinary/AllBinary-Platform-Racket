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
  "../../../../../org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer.rkt"
  "../../../../../org/allbinary/game/tick/TickableInterface.rkt")
(lazy-require ["../../../../../org/allbinary/animation/NullAnimationFactory.rkt" (NullAnimationFactory.jm_getFactoryInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/combat/destroy/DestroyedLayerProcessor.rkt" (DestroyedLayerProcessor.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/combat/weapon/WeaponProperties.rkt" (WeaponProperties.jstatic_NULL_WEAPON_PROPERTIES)])
(lazy-require ["../../../../../org/allbinary/game/configuration/GameConfigurationUtil.rkt" (GameConfigurationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/identification/BasicGroupFactory.rkt" (BasicGroupFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/score/NoScoreable.rkt" (NoScoreable.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/layer/AllBinaryLayer.rkt" (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER)])
(lazy-require ["./CollidableWeaponBehavior.rkt" (CollidableWeaponBehavior.jm_getNullInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer.rkt"))
(provide (all-from-out "../../../../../org/allbinary/game/tick/TickableInterface.rkt"))

(define WeaponLayer%
  (class MultiPlayerGameLayer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.weapon.WeaponLayer")
    (field [f_animationInterface JR.null])
    (field [f_initAnimationInterface JR.null])
    (field [f_destroyedAnimationInterface JR.null])
    (field [f_sourceLayerInterface JR.null])
    (field [f_totalDamage 0])
    (field [f_initDamage 0])
    (field [f_destroyed #f])
    (field [f_scoreableInterface JR.null])
    (field [f_movement JR.null])
    (field [f_weaponProperties JR.null])
    (field [f_multiPlayerType 0])
    (field [f_collidableWeaponBehavior JR.null])
    (define/override (jm_setCollidableInferface_1 _collidableInferface)
    (let ()
      (let/ec jreturn
        (super jm_setCollidableInferface_1 _collidableInferface)
        (JR.set-field! f_collidableWeaponBehavior this (JR.send this jm_getCollidableInferface_0)))))
    (define/public (jm_initXYZ_3 _x _y _z)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_x this _x)
        (JR.set-field! f_y this _y)
        (JR.set-field! f_z this _z))))
    (define/public (jm_init_5 _sourceLayerInterface _angle _otherAngle _weaponProperties _scoreable)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setWeaponPropertiesP_1 _weaponProperties)
        (JR.send this jm_setReadyForExplosion_1 #f)
        (JR.send this jm_setAnimationInterface_1 (JR.send this jm_getInitAnimationInterfaceP_0))
        (JR.send this jm_setOwnerLayerInterface_1 _sourceLayerInterface)
        (JR.send (JR.get-field f_collidableWeaponBehavior this) jm_init_1 _sourceLayerInterface)
        (JR.send this jm_setGroupInterfaces_0)
        (when (not (JR.null? _scoreable))
            (begin
            (JR.set-field! f_scoreableInterface this _scoreable)))
        (JR.set-field! f_totalDamage this 0)
        (JR.set-field! f_initDamage this (JR.send _weaponProperties jm_getDamage_0))
        (JR.send this jm_setDestroyed_1 #f)
        (JR.send (JR.get-field f_movement this) jm_init_3 (JR.send _weaponProperties jm_getSpeed_0) _angle _otherAngle))))
    (define/public (jm_setGroupInterfaces_0)
    (let ([_basicGroupFactory JR.null])
      (let/ec jreturn
        (set! _basicGroupFactory (BasicGroupFactory.jm_getInstance_0))
        (if (eq? (vector-ref (JR.send (JR.get-field f_sourceLayerInterface this) jm_getGroupInterface_0) 0) (JR.get-field f_ENEMY _basicGroupFactory))
            (begin
            (JR.send this jm_setGroupInterface_1 (JR.get-field f_ENEMY_ARRAY _basicGroupFactory)))
            (begin
            (JR.send this jm_setGroupInterface_1 (JR.send (JR.get-field f_sourceLayerInterface this) jm_getGroupInterface_0)))))))
    (define/override (jm_processTick_1 _allBinaryLayerManager)
    (let ([_collidableWeaponBehavior JR.null][_indexedAnimationInterface JR.null][_currentFrame JR.null])
      (let/ec jreturn
        (when (and (JR.send this jm_isExhausted_0) (not (JR.send this jm_isDestroyed_0)))
            (begin
            (if (JR.send this jm_isReadyForExplosion_0)
                (begin
                (set! _indexedAnimationInterface (JR.send this jm_getAnimationInterface_0))
                (set! _currentFrame (JR.send _indexedAnimationInterface jm_getFrame_0))
                (if (< _currentFrame (JR.i32 (- (JR.send _indexedAnimationInterface jm_getAnimationSize_0) 1)))
                    (begin
                    (JR.send _indexedAnimationInterface jm_nextFrame_0))
                    (begin
                    (JR.send this jm_setDestroyed_1 #t))))
                (begin
                (set! _collidableWeaponBehavior (JR.send this jm_getCollidableInferface_0))
                (if (JR.send _collidableWeaponBehavior jm_isCollided_0)
                    (begin
                    (JR.send this jm_setAnimationInterface_1 (JR.get-field f_destroyedAnimationInterface this))
                    (JR.send (JR.send this jm_getMovement_0) jm_stop_0)
                    (JR.send this jm_setReadyForExplosion_1 #t))
                    (begin
                    (JR.send this jm_setDestroyed_1 #t)))))))
        (JR.send (JR.get-field f_movement this) jm_process_1 this)
        (JR.set-field! f_totalDamage this (JR.i32 (+ (JR.get-field f_totalDamage this) (JR.send (JR.get-field f_weaponProperties this) jm_getDissipation_0)))))))
    (define/override (jm_isDestroyed_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_destroyed this)))))
    (define/override (jm_damage_2 _damage _damageType)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_totalDamage this (JR.i32 (+ (JR.get-field f_totalDamage this) (JR.i32 (* _damage _damage))))))))
    (define/public (jm_givePoints_1 _total)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_scoreableInterface this) jm_addPoints_1 (JR.i32 (* (JR.send (GameConfigurationUtil.jm_getInstance_0) jm_getCompetitionValue_0) _total))))))
    (define/public (jm_isExhausted_0)
    (let ()
      (let/ec jreturn
        (if (or (> (JR.get-field f_totalDamage this) (JR.send this jm_getInitDamage_0)) (< (JR.get-field f_totalDamage this) 0))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/override (jm_getDamage_1 _damageType)
    (let ([_total JR.null])
      (let/ec jreturn
        (when (not (JR.send this jm_isExhausted_0))
            (begin
            (set! _total (JR.i32 (- (JR.send this jm_getInitDamage_0) (JR.get-field f_totalDamage this))))
            (JR.send this jm_givePoints_1 _total)
            (jreturn _total)))
        (jreturn 0))))
    (define/public (jm_setDestroyed_1 _destroyed)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_destroyed this _destroyed)
        (when (JR.send this jm_isDestroyed_0)
            (begin
            (JR.set-field! f_scoreableInterface this (NoScoreable.jm_getInstance_0))
            (JR.send (DestroyedLayerProcessor.jm_getInstance_0) jm_add_1 this))))))
    (define/public (jm_getInitDamage_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_initDamage this)))))
    (define/public (jm_setAnimationInterface_1 _animationInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_animationInterface this _animationInterface))))
    (define/public (jm_getAnimationInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_animationInterface this)))))
    (define/public (jm_getInitAnimationInterfaceP_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_initAnimationInterface this)))))
    (define/public (jm_setInitAnimationInterfaceP_1 _initAnimationInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_initAnimationInterface this _initAnimationInterface))))
    (define/public (jm_getDestroyedAnimationInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_destroyedAnimationInterface this)))))
    (define/public (jm_getOwnerLayerInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_sourceLayerInterface this)))))
    (define/public (jm_setOwnerLayerInterface_1 _sourceLayerInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_sourceLayerInterface this _sourceLayerInterface))))
    (define/override (jm_paint_1 _graphics)
    (let ([_viewPosition JR.null])
      (let/ec jreturn
        (set! _viewPosition (JR.send this jm_getViewPosition_0))
        (JR.send (JR.get-field f_animationInterface this) jm_paintXY_3 _graphics (JR.i32 (- (JR.send _viewPosition jm_getX_0) (JR.send this jm_getHalfWidth_0))) (JR.i32 (- (JR.send _viewPosition jm_getY_0) (JR.send this jm_getHalfHeight_0)))))))
    (define/override (jm_paintThreed_1 _graphics)
    (let ([_viewPosition JR.null])
      (let/ec jreturn
        (set! _viewPosition (JR.send this jm_getViewPosition_0))
        (JR.send (JR.get-field f_animationInterface this) jm_paintThreedXYZ_4 _graphics (JR.i32 (- (JR.send _viewPosition jm_getX_0) (JR.send this jm_getHalfWidth_0))) (JR.i32 (- (JR.send _viewPosition jm_getY_0) (JR.send this jm_getHalfHeight_0))) (JR.i32 (- (JR.send _viewPosition jm_getZ_0) (JR.send this jm_getHalfDepth_0)))))))
    (define/public (jm_getMovement_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_movement this)))))
    (define/public (jm_setMovement_1 _movement)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_movement this _movement))))
    (define/override (jm_getType_0)
    (let ()
      (let/ec jreturn
        (jreturn (WeaponLayer.jm_getStaticType_0)))))
    (define/override (jm_getMultiPlayerType_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_multiPlayerType this)))))
    (define/public (jm_setWeaponPropertiesP_1 _weaponProperties)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_weaponProperties this _weaponProperties))))
    (define/public (jm_getWeaponPropertiesP_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_weaponProperties this)))))
    (define/override (jm_implmentsTickableInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/override (jm_set_1 _gl)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_initAnimationInterface this) jm_set_1 _gl))))))
(define (WeaponLayer.jclassValue) WeaponLayer%)
(JR.registerType "WeaponLayer" WeaponLayer%)

(JR.registerClass! WeaponLayer% MultiPlayerGameLayer% #f)

(define (WeaponLayer.jinit_8 this _name _remoteInfo _multiPlayerType _movement _animationInterface _destroyedAnimationInterface _rectangle _viewPosition)
  (MultiPlayerGameLayer.jinit_5 this _remoteInfo (JR.get-field f_NONE_ARRAY (BasicGroupFactory.jm_getInstance_0)) _name _rectangle _viewPosition)
    (JR.set-field! f_animationInterface this (JR.send (NullAnimationFactory.jm_getFactoryInstance_0) jm_getInstance_1 0))
    
    
    (JR.set-field! f_sourceLayerInterface this (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER))
    
    
    (JR.set-field! f_destroyed this #t)
    (JR.set-field! f_scoreableInterface this (NoScoreable.jm_getInstance_0))
    
    (JR.set-field! f_weaponProperties this (WeaponProperties.jstatic_NULL_WEAPON_PROPERTIES))
    
    (JR.set-field! f_collidableWeaponBehavior this (CollidableWeaponBehavior.jm_getNullInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_initAnimationInterface this _animationInterface)
        (JR.send this jm_setAnimationInterface_1 _animationInterface)
        (JR.set-field! f_destroyedAnimationInterface this _destroyedAnimationInterface)
        (JR.set-field! f_movement this _movement)
        (JR.set-field! f_multiPlayerType this _multiPlayerType))))
(define (WeaponLayer.jnew_8 _name _remoteInfo _multiPlayerType _movement _animationInterface _destroyedAnimationInterface _rectangle _viewPosition)
  (JR.clinitChain MultiPlayerGameLayer%)
  (define this (new WeaponLayer% [jclass "WeaponLayer"]))
  (WeaponLayer.jinit_8 this _name _remoteInfo _multiPlayerType _movement _animationInterface _destroyedAnimationInterface _rectangle _viewPosition)
  this)

(define (WeaponLayer.jm_getStaticType_0)
  (JR.clinitChain MultiPlayerGameLayer%)
    (let ()
      (let/ec jreturn
        (jreturn 0))))



