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
  "../../../../../../../org/allbinary/layer/AllBinaryLayerCircularPool.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/layer/AllBinaryLayerCircularPool.rkt"))

(define HealLayerCircularStaticPool%
  (class AllBinaryLayerCircularPool%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.layer.pickup.health.HealLayerCircularStaticPool")
    (define/public (jm_visit_1 _sourceLayerInterface)
    (let ([_healLayer JR.null][_healthInterfaceCompositeInterface JR.null][_healthInterface JR.null])
      (let/ec jreturn
        (set! _healLayer (JR.send this jm_getNextInstance_0))
        (set! _healthInterfaceCompositeInterface _sourceLayerInterface)
        (set! _healthInterface (JR.send _healthInterfaceCompositeInterface jm_getHealthInterface_0))
        (JR.send _healLayer jm_visit_1 _healthInterface))))))
(define (HealLayerCircularStaticPool.jclassValue) HealLayerCircularStaticPool%)
(JR.registerType "HealLayerCircularStaticPool" HealLayerCircularStaticPool%)

(JR.registerClass! HealLayerCircularStaticPool% AllBinaryLayerCircularPool% #f)

(define (HealLayerCircularStaticPool.jinit_2 this _allbinaryLayerFactoryInterface _total)
  (AllBinaryLayerCircularPool.jinit_0 this)
    (let ()
      (let/ec jreturn
        (send this jm_initAllBinaryLayerCircularPool_2 _allbinaryLayerFactoryInterface _total))))
(define (HealLayerCircularStaticPool.jnew_2 _allbinaryLayerFactoryInterface _total)
  (JR.clinitChain AllBinaryLayerCircularPool%)
  (define this (new HealLayerCircularStaticPool% [jclass "HealLayerCircularStaticPool"]))
  (HealLayerCircularStaticPool.jinit_2 this _allbinaryLayerFactoryInterface _total)
  this)



