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
  "../../../../../org/allbinary/layer/AllBinaryLayerCircularPool.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/layer/AllBinaryLayerCircularPool.rkt"))

(define PickupLayerCircularStaticPool%
  (class AllBinaryLayerCircularPool%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.pickup.PickupLayerCircularStaticPool")
    (define/public (jm_getInstanceXYZ_4 _pickedUpLayerInterfaceFactoryInterface _x _y _z)
    (let ([_pickupLayer JR.null])
      (let/ec jreturn
        (set! _pickupLayer (JR.send this jm_getNextInstance_0))
        (JR.send _pickupLayer jm_initXYZ_3 _x _y _z)
        (JR.send _pickupLayer jm_init_2 _pickedUpLayerInterfaceFactoryInterface (JR.send _pickedUpLayerInterfaceFactoryInterface jm_getAnimationInterface_0))
        (jreturn _pickupLayer))))))
(define (PickupLayerCircularStaticPool.jclassValue) PickupLayerCircularStaticPool%)
(JR.registerType "PickupLayerCircularStaticPool" PickupLayerCircularStaticPool%)

(JR.registerClass! PickupLayerCircularStaticPool% AllBinaryLayerCircularPool% #f)

(define PickupLayerCircularStaticPool.jcell_SINGLETON 'jnone)
(define (PickupLayerCircularStaticPool.jstatic_SINGLETON)
  (JR.clinitChain AllBinaryLayerCircularPool%)
  (when (eq? PickupLayerCircularStaticPool.jcell_SINGLETON 'jnone) (set! PickupLayerCircularStaticPool.jcell_SINGLETON (PickupLayerCircularStaticPool.jnew_0)))
  PickupLayerCircularStaticPool.jcell_SINGLETON)
(define (PickupLayerCircularStaticPool.jsetstatic_SINGLETON value)
  (JR.clinitChain AllBinaryLayerCircularPool%) (set! PickupLayerCircularStaticPool.jcell_SINGLETON value))

(define (PickupLayerCircularStaticPool.jinit_0 this)
  (AllBinaryLayerCircularPool.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (PickupLayerCircularStaticPool.jnew_0)
  (JR.clinitChain AllBinaryLayerCircularPool%)
  (define this (new PickupLayerCircularStaticPool% [jclass "PickupLayerCircularStaticPool"]))
  (PickupLayerCircularStaticPool.jinit_0 this)
  this)

(define (PickupLayerCircularStaticPool.jm_getInstance_0)
  (JR.clinitChain AllBinaryLayerCircularPool%)
    (let ()
      (let/ec jreturn
        (jreturn (PickupLayerCircularStaticPool.jstatic_SINGLETON)))))



