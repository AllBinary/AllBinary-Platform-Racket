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
  "../../../../../../../org/allbinary/layer/AllBinaryLayerCircularPool.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/layer/AllBinaryLayerCircularPool.rkt"))

(define LifeLayerCircularStaticPool%
  (class AllBinaryLayerCircularPool%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.layer.pickup.life.LifeLayerCircularStaticPool")
    (define/public (jm_visit_1 _sourceLayerInterface)
    (let ([_lifeLayer JR.null][_lifeInterfaceCompositeInterface JR.null][_lifeInterface JR.null])
      (let/ec jreturn
        (set! _lifeLayer (JR.send this jm_getNextInstance_0))
        (set! _lifeInterfaceCompositeInterface _sourceLayerInterface)
        (set! _lifeInterface (JR.send _lifeInterfaceCompositeInterface jm_getLifeInterface_0))
        (JR.send _lifeLayer jm_visit_1 _lifeInterface))))))
(define (LifeLayerCircularStaticPool.jclassValue) LifeLayerCircularStaticPool%)
(JR.registerType "LifeLayerCircularStaticPool" LifeLayerCircularStaticPool%)

(JR.registerClass! LifeLayerCircularStaticPool% AllBinaryLayerCircularPool% #f)

(define (LifeLayerCircularStaticPool.jinit_2 this _allbinaryLayerFactoryInterface _total)
  (AllBinaryLayerCircularPool.jinit_0 this)
    (let ()
      (let/ec jreturn
        (send this jm_initAllBinaryLayerCircularPool_2 _allbinaryLayerFactoryInterface _total))))
(define (LifeLayerCircularStaticPool.jnew_2 _allbinaryLayerFactoryInterface _total)
  (JR.clinitChain AllBinaryLayerCircularPool%)
  (define this (new LifeLayerCircularStaticPool% [jclass "LifeLayerCircularStaticPool"]))
  (LifeLayerCircularStaticPool.jinit_2 this _allbinaryLayerFactoryInterface _total)
  this)



