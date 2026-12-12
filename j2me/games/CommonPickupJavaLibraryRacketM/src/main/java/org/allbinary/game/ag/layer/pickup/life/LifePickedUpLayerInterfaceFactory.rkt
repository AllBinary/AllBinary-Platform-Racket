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
;; package org.allbinary.game.ag.layer.pickup.life

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../org/allbinary/game/layer/pickup/PickedUpLayerInterfaceFactory.rkt"
  "../../../../../../../org/allbinary/game/layer/pickup/PickupProcessorInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.rkt" (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/game/layer/pickup/CountedPickedUpLayerInterfaceFactory.rkt" (CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY)])
(lazy-require ["../../../../../../../org/allbinary/game/layer/pickup/IconLayerFactory.rkt" (IconLayerFactory.jm_getInstance_3)])
(lazy-require ["../../../../../../../org/allbinary/game/layer/pickup/PickedUpLayerTypeFactory.rkt" (PickedUpLayerTypeFactory.jm_getInstance_0)])
(lazy-require ["./LifeLayerCircularStaticPool.rkt" (LifeLayerCircularStaticPool.jnew_2)])
(lazy-require ["./LifeLayerFactory.rkt" (LifeLayerFactory.jnew_0)])
(lazy-require ["./LifeResources.rkt" (LifeResources.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/game/layer/pickup/PickedUpLayerInterfaceFactory.rkt"))
(provide (all-from-out "../../../../../../../org/allbinary/game/layer/pickup/PickupProcessorInterface.rkt"))

(define LifePickedUpLayerInterfaceFactory%
  (class PickedUpLayerInterfaceFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.layer.pickup.life.LifePickedUpLayerInterfaceFactory")
    (field [f_pool JR.null])
    (define/public (jm_getTotal_0)
    (let ()
      (let/ec jreturn
        (jreturn 1))))
    (define/public (jm_process_1 _sourceLayerInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_pool this) jm_visit_1 _sourceLayerInterface))))))
(define (LifePickedUpLayerInterfaceFactory.jclassValue) LifePickedUpLayerInterfaceFactory%)
(JR.registerType "LifePickedUpLayerInterfaceFactory" LifePickedUpLayerInterfaceFactory%)

(JR.registerClass! LifePickedUpLayerInterfaceFactory% PickedUpLayerInterfaceFactory% #f)

(define LifePickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface 'jnone)
(define (LifePickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface)
  (JR.clinitChain PickedUpLayerInterfaceFactory%)
  (when (eq? LifePickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface 'jnone) (set! LifePickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface (CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY)))
  LifePickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface)
(define (LifePickedUpLayerInterfaceFactory.jsetstatic_pickedUpLayerInterfaceFactoryInterface value)
  (JR.clinitChain PickedUpLayerInterfaceFactory%) (set! LifePickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface value))

(define (LifePickedUpLayerInterfaceFactory.jinit_0 this)
  (PickedUpLayerInterfaceFactory.jinit_3 this (JR.get-field f_LIFE (PickedUpLayerTypeFactory.jm_getInstance_0)) (IconLayerFactory.jm_getInstance_3 (JR.send (JR.send (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) jm_get_1 (JR.get-field f_RESOURCE (LifeResources.jm_getInstance_0))) jm_getInstance_1 0) 10 10) (JR.send (JR.send (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) jm_get_1 (JR.get-field f_RESOURCE (LifeResources.jm_getInstance_0))) jm_getInstance_1 0))
    (JR.set-field! f_pool this (LifeLayerCircularStaticPool.jnew_2 (LifeLayerFactory.jnew_0) 1))
    (let ()
      (let/ec jreturn
        (void))))
(define (LifePickedUpLayerInterfaceFactory.jnew_0)
  (JR.clinitChain PickedUpLayerInterfaceFactory%)
  (define this (new LifePickedUpLayerInterfaceFactory% [jclass "LifePickedUpLayerInterfaceFactory"]))
  (LifePickedUpLayerInterfaceFactory.jinit_0 this)
  this)

(define (LifePickedUpLayerInterfaceFactory.jm_init_0)
  (JR.clinitChain PickedUpLayerInterfaceFactory%)
    (let ()
      (let/ec jreturn
        (set! LifePickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface (LifePickedUpLayerInterfaceFactory.jnew_0)))))

(define (LifePickedUpLayerInterfaceFactory.jm_getInstance_0)
  (JR.clinitChain PickedUpLayerInterfaceFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (LifePickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface)))))



