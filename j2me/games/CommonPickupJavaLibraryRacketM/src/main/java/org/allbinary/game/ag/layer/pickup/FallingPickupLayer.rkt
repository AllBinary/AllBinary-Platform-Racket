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
;; package org.allbinary.game.ag.layer.pickup

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/game/layer/pickup/PickupLayer.rkt"
  "../../../../../../org/allbinary/game/tick/TickableInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/animation/NullAnimationFactory.rkt" (NullAnimationFactory.jm_getFactoryInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/layer/pickup/CountedPickedUpLayerInterfaceFactory.rkt" (CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY)])
(lazy-require ["../../../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/Rectangle.rkt" (Rectangle.jnew_3)])
(lazy-require ["../../../../../../org/allbinary/view/ViewPosition.rkt" (ViewPosition.jm_getInstanceD_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/game/layer/pickup/PickupLayer.rkt"))
(provide (all-from-out "../../../../../../org/allbinary/game/tick/TickableInterface.rkt"))

(define FallingPickupLayer%
  (class PickupLayer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.layer.pickup.FallingPickupLayer")
    (define/override (jm_processTick_1 _allBinaryLayerManager)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setPosition_3 (JR.get-field f_x this) (JR.i32 (+ (JR.get-field f_y this) 1)) (JR.get-field f_z this)))))
    (define/override (jm_implmentsTickableInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))))
(define (FallingPickupLayer.jclassValue) FallingPickupLayer%)
(JR.registerType "FallingPickupLayer" FallingPickupLayer%)

(JR.registerClass! FallingPickupLayer% PickupLayer% #f)

(define FallingPickupLayer.jcell_NAME 'jnone)
(define (FallingPickupLayer.jstatic_NAME)
  (JR.clinitChain PickupLayer%)
  (when (eq? FallingPickupLayer.jcell_NAME 'jnone) (set! FallingPickupLayer.jcell_NAME "FallingPickupLayer"))
  FallingPickupLayer.jcell_NAME)
(define (FallingPickupLayer.jsetstatic_NAME value)
  (JR.clinitChain PickupLayer%) (set! FallingPickupLayer.jcell_NAME value))

(define (FallingPickupLayer.jinit_1 this _remoteInfo)
  (PickupLayer.jinit_7 this (FallingPickupLayer.jstatic_NAME) _remoteInfo 0 (CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY) (JR.send (NullAnimationFactory.jm_getFactoryInstance_0) jm_getInstance_1 0) (Rectangle.jnew_3 (JR.get-field f_ZERO_ZERO (PointFactory.jm_getInstance_0)) 0 0) (ViewPosition.jm_getInstanceD_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (FallingPickupLayer.jnew_1 _remoteInfo)
  (JR.clinitChain PickupLayer%)
  (define this (new FallingPickupLayer% [jclass "FallingPickupLayer"]))
  (FallingPickupLayer.jinit_1 this _remoteInfo)
  this)



