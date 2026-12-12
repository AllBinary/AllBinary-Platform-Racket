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
;; package org.allbinary.game.ag.layer.pickup.points

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../org/allbinary/game/layer/pickup/PickedUpLayerInterfaceFactory.rkt"
  "../../../../../../../org/allbinary/game/layer/pickup/PickupProcessorInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.rkt" (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/game/configuration/GameConfigurationUtil.rkt" (GameConfigurationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/game/layer/pickup/CountedPickedUpLayerInterfaceFactory.rkt" (CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY)])
(lazy-require ["../../../../../../../org/allbinary/game/layer/pickup/IconLayerFactory.rkt" (IconLayerFactory.jm_getInstance_3)])
(lazy-require ["../../../../../../../org/allbinary/game/layer/pickup/PickedUpLayerTypeFactory.rkt" (PickedUpLayerTypeFactory.jm_getInstance_0)])
(lazy-require ["./PointsLayerCircularStaticPool.rkt" (PointsLayerCircularStaticPool.jnew_2)])
(lazy-require ["./PointsLayerFactory.rkt" (PointsLayerFactory.jnew_1)])
(lazy-require ["./PointsResources.rkt" (PointsResources.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/game/layer/pickup/PickedUpLayerInterfaceFactory.rkt"))
(provide (all-from-out "../../../../../../../org/allbinary/game/layer/pickup/PickupProcessorInterface.rkt"))

(define Points30kPickedUpLayerInterfaceFactory%
  (class PickedUpLayerInterfaceFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.layer.pickup.points.Points30kPickedUpLayerInterfaceFactory")
    (field [f_pool JR.null])
    (define/public (jm_getTotal_0)
    (let ()
      (let/ec jreturn
        (jreturn 1))))
    (define/public (jm_process_1 _sourceLayerInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_pool this) jm_visit_1 _sourceLayerInterface))))))
(define (Points30kPickedUpLayerInterfaceFactory.jclassValue) Points30kPickedUpLayerInterfaceFactory%)
(JR.registerType "Points30kPickedUpLayerInterfaceFactory" Points30kPickedUpLayerInterfaceFactory%)

(JR.registerClass! Points30kPickedUpLayerInterfaceFactory% PickedUpLayerInterfaceFactory% #f)

(define Points30kPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface 'jnone)
(define (Points30kPickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface)
  (JR.clinitChain PickedUpLayerInterfaceFactory%)
  (when (eq? Points30kPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface 'jnone) (set! Points30kPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface (CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY)))
  Points30kPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface)
(define (Points30kPickedUpLayerInterfaceFactory.jsetstatic_pickedUpLayerInterfaceFactoryInterface value)
  (JR.clinitChain PickedUpLayerInterfaceFactory%) (set! Points30kPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface value))

(define (Points30kPickedUpLayerInterfaceFactory.jinit_0 this)
  (PickedUpLayerInterfaceFactory.jinit_3 this (JR.get-field f_POINTS (PickedUpLayerTypeFactory.jm_getInstance_0)) (IconLayerFactory.jm_getInstance_3 (JR.send (JR.send (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) jm_get_1 (JR.get-field f_RESOURCE_3 (PointsResources.jm_getInstance_0))) jm_getInstance_1 0) 10 10) (JR.send (JR.send (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) jm_get_1 (JR.get-field f_RESOURCE_3 (PointsResources.jm_getInstance_0))) jm_getInstance_1 0))
    (JR.set-field! f_pool this (PointsLayerCircularStaticPool.jnew_2 (PointsLayerFactory.jnew_1 (JR.i32 (* (JR.send (GameConfigurationUtil.jm_getInstance_0) jm_getCompetitionValue_0) 30000))) 1))
    (let ()
      (let/ec jreturn
        (void))))
(define (Points30kPickedUpLayerInterfaceFactory.jnew_0)
  (JR.clinitChain PickedUpLayerInterfaceFactory%)
  (define this (new Points30kPickedUpLayerInterfaceFactory% [jclass "Points30kPickedUpLayerInterfaceFactory"]))
  (Points30kPickedUpLayerInterfaceFactory.jinit_0 this)
  this)

(define (Points30kPickedUpLayerInterfaceFactory.jm_init_0)
  (JR.clinitChain PickedUpLayerInterfaceFactory%)
    (let ()
      (let/ec jreturn
        (set! Points30kPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface (Points30kPickedUpLayerInterfaceFactory.jnew_0)))))

(define (Points30kPickedUpLayerInterfaceFactory.jm_getInstance_0)
  (JR.clinitChain PickedUpLayerInterfaceFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (Points30kPickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface)))))



