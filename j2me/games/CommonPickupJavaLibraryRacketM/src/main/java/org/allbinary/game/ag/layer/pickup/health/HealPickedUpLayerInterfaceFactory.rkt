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
;; package org.allbinary.game.ag.layer.pickup.health

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../org/allbinary/game/layer/pickup/PickedUpLayerInterfaceFactory.rkt"
  "../../../../../../../org/allbinary/game/layer/pickup/PickupProcessorInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.rkt" (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/game/layer/pickup/CountedPickedUpLayerInterfaceFactory.rkt" (CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY)])
(lazy-require ["../../../../../../../org/allbinary/game/layer/pickup/IconLayerFactory.rkt" (IconLayerFactory.jm_getInstance_3)])
(lazy-require ["../../../../../../../org/allbinary/game/layer/pickup/PickedUpLayerTypeFactory.rkt" (PickedUpLayerTypeFactory.jm_getInstance_0)])
(lazy-require ["./HealLayerCircularStaticPool.rkt" (HealLayerCircularStaticPool.jnew_2)])
(lazy-require ["./HealLayerFactory.rkt" (HealLayerFactory.jnew_0)])
(lazy-require ["./HealthResources.rkt" (HealthResources.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/game/layer/pickup/PickedUpLayerInterfaceFactory.rkt"))
(provide (all-from-out "../../../../../../../org/allbinary/game/layer/pickup/PickupProcessorInterface.rkt"))

(define HealPickedUpLayerInterfaceFactory%
  (class PickedUpLayerInterfaceFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.layer.pickup.health.HealPickedUpLayerInterfaceFactory")
    (field [f_pool JR.null])
    (define/public (jm_getTotal_0)
    (let ()
      (let/ec jreturn
        (jreturn 1))))
    (define/public (jm_process_1 _sourceLayerInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_pool this) jm_visit_1 _sourceLayerInterface))))))
(define (HealPickedUpLayerInterfaceFactory.jclassValue) HealPickedUpLayerInterfaceFactory%)
(JR.registerType "HealPickedUpLayerInterfaceFactory" HealPickedUpLayerInterfaceFactory%)

(JR.registerClass! HealPickedUpLayerInterfaceFactory% PickedUpLayerInterfaceFactory% #f)

(define HealPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface 'jnone)
(define (HealPickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface)
  (JR.clinitChain PickedUpLayerInterfaceFactory%)
  (when (eq? HealPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface 'jnone) (set! HealPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface (CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY)))
  HealPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface)
(define (HealPickedUpLayerInterfaceFactory.jsetstatic_pickedUpLayerInterfaceFactoryInterface value)
  (JR.clinitChain PickedUpLayerInterfaceFactory%) (set! HealPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface value))

(define (HealPickedUpLayerInterfaceFactory.jinit_0 this)
  (PickedUpLayerInterfaceFactory.jinit_3 this (JR.get-field f_HEAL (PickedUpLayerTypeFactory.jm_getInstance_0)) (IconLayerFactory.jm_getInstance_3 (JR.send (JR.send (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) jm_get_1 (JR.get-field f_RESOURCE (HealthResources.jm_getInstance_0))) jm_getInstance_1 0) 10 10) (JR.send (JR.send (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) jm_get_1 (JR.get-field f_RESOURCE (HealthResources.jm_getInstance_0))) jm_getInstance_1 0))
    (JR.set-field! f_pool this (HealLayerCircularStaticPool.jnew_2 (HealLayerFactory.jnew_0) 1))
    (let ()
      (let/ec jreturn
        (void))))
(define (HealPickedUpLayerInterfaceFactory.jnew_0)
  (JR.clinitChain PickedUpLayerInterfaceFactory%)
  (define this (new HealPickedUpLayerInterfaceFactory% [jclass "HealPickedUpLayerInterfaceFactory"]))
  (HealPickedUpLayerInterfaceFactory.jinit_0 this)
  this)

(define (HealPickedUpLayerInterfaceFactory.jm_init_0)
  (JR.clinitChain PickedUpLayerInterfaceFactory%)
    (let ()
      (let/ec jreturn
        (set! HealPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface (HealPickedUpLayerInterfaceFactory.jnew_0)))))

(define (HealPickedUpLayerInterfaceFactory.jm_getInstance_0)
  (JR.clinitChain PickedUpLayerInterfaceFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (HealPickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface)))))



