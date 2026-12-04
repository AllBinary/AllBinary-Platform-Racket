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
  "./PickupLayer.rkt")
(lazy-require ["../../../../../org/allbinary/animation/NullAnimationFactory.rkt" (NullAnimationFactory.jm_getFactoryInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/multiplayer/layer/RemoteInfo.rkt" (RemoteInfo.jstatic_REMOTE_INFO)])
(lazy-require ["../../../../../org/allbinary/game/view/TileLayerPositionIntoViewPosition.rkt" (TileLayerPositionIntoViewPosition.jnew_0)])
(lazy-require ["../../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/Rectangle.rkt" (Rectangle.jnew_3)])
(lazy-require ["../../../../../org/allbinary/view/event/ViewPositionEventHandler.rkt" (ViewPositionEventHandler.jm_getInstance_0)])
(lazy-require ["./CountedPickedUpLayerInterfaceFactory.rkt" (CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY)])
(provide (all-defined-out))
(provide (all-from-out "./PickupLayer.rkt"))

(define RaceTrackPickupLayer%
  (class PickupLayer%
    (super-new)
    (field [f_viewPositionEventHandler JR.null])
    (define/public (jm_setTiledLayer_1 _tiledLayer)
    (let ([_viewPosition JR.null])
      (let/ec jreturn
        (set! _viewPosition (send this jm_getViewPosition_0))
        (send _viewPosition jm_setTiledLayer_1 _tiledLayer)
        (send (get-field f_viewPositionEventHandler this) jm_addListener_1 this))))
    (define/override (jm_setDestroyed_1 _destroyed)
    (let ()
      (let/ec jreturn
        (super jm_setDestroyed_1 _destroyed)
        (when (send this jm_isDestroyed_0)
            (begin
            (send (get-field f_viewPositionEventHandler this) jm_removeListener_1 this))))))))
(define (RaceTrackPickupLayer.jclassValue) RaceTrackPickupLayer%)

(JR.registerClass! RaceTrackPickupLayer% PickupLayer% #f)

(define RaceTrackPickupLayer.jcell_NAME 'jnone)
(define (RaceTrackPickupLayer.jstatic_NAME)
  (JR.clinitChain PickupLayer%)
  (when (eq? RaceTrackPickupLayer.jcell_NAME 'jnone) (set! RaceTrackPickupLayer.jcell_NAME "RaceTrackPickupLayer"))
  RaceTrackPickupLayer.jcell_NAME)
(define (RaceTrackPickupLayer.jsetstatic_NAME value)
  (JR.clinitChain PickupLayer%) (set! RaceTrackPickupLayer.jcell_NAME value))

(define (RaceTrackPickupLayer.jinit_0 this)
  (PickupLayer.jinit_7 this (RaceTrackPickupLayer.jstatic_NAME) (RemoteInfo.jstatic_REMOTE_INFO) 0 (CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY) (JR.className (NullAnimationFactory.jm_getFactoryInstance_0)) (Rectangle.jnew_3 (get-field f_ZERO_ZERO (PointFactory.jm_getInstance_0)) 0 0) (TileLayerPositionIntoViewPosition.jnew_0))
    (set-field! f_viewPositionEventHandler this (ViewPositionEventHandler.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (RaceTrackPickupLayer.jnew_0)
  (JR.clinitChain PickupLayer%)
  (define this (new RaceTrackPickupLayer% [jclass "RaceTrackPickupLayer"]))
  (RaceTrackPickupLayer.jinit_0 this)
  this)



