#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2006 AllBinary 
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
;; package org.allbinary.game.layer.waypoint

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/layer/AdvancedRTSGameLayer.rkt")
(lazy-require ["../../../../../org/allbinary/game/health/Health.rkt" (Health.jnew_1)])
(lazy-require ["../../../../../org/allbinary/game/input/form/NullRTSFormInputFactory.rkt" (NullRTSFormInputFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/AdvancedRTSProperties.rkt" (AdvancedRTSProperties.jm_createProperties_0)])
(lazy-require ["../../../../../org/allbinary/game/view/TileLayerPositionIntoViewPosition.rkt" (TileLayerPositionIntoViewPosition.jnew_0)])
(lazy-require ["../../../../../org/allbinary/media/audio/AttackSound.rkt" (AttackSound.jm_getInstance_0)])
(lazy-require ["./CollidableWaypointBehavior.rkt" (CollidableWaypointBehavior.jnew_1)])
(lazy-require ["./Waypoint.rkt" (Waypoint.jnew_2)])
(lazy-require ["./WaypointCellPositionHistory.rkt" (WaypointCellPositionHistory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/layer/AdvancedRTSGameLayer.rkt"))

(define WaypointLayer%
  (class AdvancedRTSGameLayer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.waypoint.WaypointLayer")
    (define/override (jm_construct_1 _rtsPlayerLayerInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_percentCompleteP this 100)
        (JR.send this jm_initVisibility_1 _rtsPlayerLayerInterface))))
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (when (JR.send this jm_isVisible_0)
            (begin
            (super jm_paint_1 _graphics))))))
    (define/override (jm_processTick_1 _allBinaryLayerManager)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "processTick" _e)))])
            (JR.send (JR.get-field f_indexedButShouldBeRotationAnimationInterface this) jm_nextFrame_0)))))
    (define/override (jm_damage_2 _damage _damageType)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_getDamage_1 _damageType)
    (let ()
      (let/ec jreturn
        (jreturn 0))))
    (define/override (jm_setDestroyed_1 _destroyed)
    (let ()
      (let/ec jreturn
        (super jm_setDestroyed_1 _destroyed)
        (when (JR.send this jm_isDestroyed_0)
            (begin
            (JR.send (WaypointCellPositionHistory.jm_getInstance_0) jm_removeLayer_1 this))))))
    (define/override (jm_getType_0)
    (let ()
      (let/ec jreturn
        (jreturn (WaypointLayer.jm_getStaticType_0)))))
    (define/override (jm_isSelfUpgradeable_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))))
(define (WaypointLayer.jclassValue) WaypointLayer%)
(JR.registerType "WaypointLayer" WaypointLayer%)

(JR.registerClass! WaypointLayer% AdvancedRTSGameLayer% #f)

(define (WaypointLayer.jinit_10 this _remoteInfo _parentLayer _groupInterface _rootName _name _animationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y)
  (AdvancedRTSGameLayer.jinit_18 this _remoteInfo _parentLayer (AdvancedRTSProperties.jm_createProperties_0) _groupInterface _rootName _name (Health.jnew_1 1000) (NullRTSFormInputFactory.jm_getInstance_0) _animationInterfaceFactoryInterface _animationInterfaceFactoryInterface _animationInterfaceFactoryInterface _animationInterfaceFactoryInterface _animationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y (TileLayerPositionIntoViewPosition.jnew_0))
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setCollidableInferface_1 (CollidableWaypointBehavior.jnew_1 #t))
        (JR.send (JR.send this jm_getWaypointBehavior_0) jm_setWaypoint_1 (Waypoint.jnew_2 this (AttackSound.jm_getInstance_0)))
        (JR.send this jm_setAnimationInterface_1 (JR.get-field f_indexedButShouldBeRotationAnimationInterface this)))))
(define (WaypointLayer.jnew_10 _remoteInfo _parentLayer _groupInterface _rootName _name _animationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y)
  (JR.clinitChain AdvancedRTSGameLayer%)
  (define this (new WaypointLayer% [jclass "WaypointLayer"]))
  (WaypointLayer.jinit_10 this _remoteInfo _parentLayer _groupInterface _rootName _name _animationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y)
  this)

(define (WaypointLayer.jm_getStaticType_0)
  (JR.clinitChain AdvancedRTSGameLayer%)
    (let ()
      (let/ec jreturn
        (jreturn 4))))



