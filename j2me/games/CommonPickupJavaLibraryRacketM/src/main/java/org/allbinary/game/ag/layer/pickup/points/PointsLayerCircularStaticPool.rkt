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
  "../../../../../../../org/allbinary/layer/AllBinaryLayerCircularPool.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/layer/AllBinaryLayerCircularPool.rkt"))

(define PointsLayerCircularStaticPool%
  (class AllBinaryLayerCircularPool%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.layer.pickup.points.PointsLayerCircularStaticPool")
    (define/public (jm_visit_1 _sourceLayerInterface)
    (let ([_pointsLayer JR.null][_scoreableInterface JR.null])
      (let/ec jreturn
        (set! _pointsLayer (JR.send this jm_getNextInstance_0))
        (set! _scoreableInterface _sourceLayerInterface)
        (JR.send _pointsLayer jm_visit_1 _scoreableInterface))))))
(define (PointsLayerCircularStaticPool.jclassValue) PointsLayerCircularStaticPool%)
(JR.registerType "PointsLayerCircularStaticPool" PointsLayerCircularStaticPool%)

(JR.registerClass! PointsLayerCircularStaticPool% AllBinaryLayerCircularPool% #f)

(define (PointsLayerCircularStaticPool.jinit_2 this _allbinaryLayerFactoryInterface _total)
  (AllBinaryLayerCircularPool.jinit_0 this)
    (let ()
      (let/ec jreturn
        (send this jm_initAllBinaryLayerCircularPool_2 _allbinaryLayerFactoryInterface _total))))
(define (PointsLayerCircularStaticPool.jnew_2 _allbinaryLayerFactoryInterface _total)
  (JR.clinitChain AllBinaryLayerCircularPool%)
  (define this (new PointsLayerCircularStaticPool% [jclass "PointsLayerCircularStaticPool"]))
  (PointsLayerCircularStaticPool.jinit_2 this _allbinaryLayerFactoryInterface _total)
  this)



