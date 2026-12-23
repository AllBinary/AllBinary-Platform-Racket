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
;; package org.allbinary.game.ag.ai.scroller

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/game/ai/BasicAI.rkt"
  "../../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../../javax/microedition/lcdui/Canvas.rkt" (Canvas.jstatic_DOWN Canvas.jstatic_UP Canvas.jstatic_RIGHT Canvas.jstatic_LEFT)])
(lazy-require ["../../../../../../org/allbinary/game/identification/BasicGroupFactory.rkt" (BasicGroupFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/layer/identification/GroupLayerManagerListener.rkt" (GroupLayerManagerListener.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/layer/weapon/WeaponLayer.rkt" (WeaponLayer.jm_getStaticType_0)])
(lazy-require ["../../../../../../org/allbinary/layer/AllBinaryLayer.rkt" (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER)])
(lazy-require ["../../../../../../org/allbinary/logic/math/MathUtil.rkt" (MathUtil.jm_getInstance_0)])
(lazy-require ["./BasePatrolAI.rkt" (BasePatrolAI.jstatic_MAX_DISTANCE)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/game/ai/BasicAI.rkt"))

(define FlockingAI%
  (class BasicAI%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.ai.scroller.FlockingAI")
    (field [f_allowedDistance 0])
    (define/override (jm_processAI_1 _allBinaryLayerManager)
    (let ([_maxDistance JR.null][_farAllbinaryLayer JR.null][_groupLayerManagerListener JR.null][_list JR.null][_size JR.null][_allBinaryLayer JR.null][_ownerLayerInterface JR.null][_distance JR.null][_index JR.null])
      (let/ec jreturn
        (set! _maxDistance 0)
        (set! _farAllbinaryLayer (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER))
        (set! _groupLayerManagerListener (GroupLayerManagerListener.jm_getInstance_0))
        (set! _list (JR.send _groupLayerManagerListener jm_getList_1 (JR.get-field f_ENEMY (BasicGroupFactory.jm_getInstance_0))))
        (set! _size (JR.send _list jm_size_0))
        (set! _allBinaryLayer JR.null)
        (set! _ownerLayerInterface JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _allBinaryLayer (JR.send _list jm_get_1 _index))
            (when (not (= (JR.send _allBinaryLayer jm_getType_0) (WeaponLayer.jm_getStaticType_0)))
                (begin
                (set! _distance (JR.send this jm_getXYDistance_1 _allBinaryLayer))
                (when (> _distance _maxDistance)
                    (begin
                    (set! _maxDistance _distance)
                    (set! _farAllbinaryLayer _allBinaryLayer)
                    (when (> _distance (JR.get-field f_allowedDistance this))
                        (begin
                        (jbreak (void)))))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (when (> _maxDistance (JR.get-field f_allowedDistance this))
            (begin
            (when (not (eq? _farAllbinaryLayer (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER)))
                (begin
                (set! _ownerLayerInterface (JR.send this jm_getOwnerLayerInterface_0))
                (if (< (JR.send _farAllbinaryLayer jm_getXP_0) (JR.send _ownerLayerInterface jm_getXP_0))
                    (begin
                    (JR.send this jm_processKeyAI_1 (Canvas.jstatic_LEFT)))
                    (if (> (JR.send _farAllbinaryLayer jm_getXP_0) (JR.send _ownerLayerInterface jm_getXP_0))
                    (begin
                    (JR.send this jm_processKeyAI_1 (Canvas.jstatic_RIGHT)))
                    (if (> (JR.send _farAllbinaryLayer jm_getYP_0) (JR.send _ownerLayerInterface jm_getYP_0))
                    (begin
                    (JR.send this jm_processKeyAI_1 (Canvas.jstatic_UP)))
                    (when (< (JR.send _farAllbinaryLayer jm_getYP_0) (JR.send _ownerLayerInterface jm_getYP_0))
                    (begin
                    (JR.send this jm_processKeyAI_1 (Canvas.jstatic_DOWN))))))))))))))
    (define/public (jm_getXYDistance_1 _allBinaryLayer)
    (let ([_ownerLayerInterface JR.null][_xTotalDistance JR.null][_yTotalDistance JR.null][_mathUtil JR.null][_totalDistance JR.null])
      (let/ec jreturn
        (set! _ownerLayerInterface (JR.send this jm_getOwnerLayerInterface_0))
        (set! _xTotalDistance (JR.i32 (- (JR.i32 (+ (JR.send _allBinaryLayer jm_getXP_0) (JR.send _allBinaryLayer jm_getHalfWidth_0))) (JR.i32 (+ (JR.send _ownerLayerInterface jm_getXP_0) (JR.send _ownerLayerInterface jm_getHalfWidth_0))))))
        (set! _yTotalDistance (JR.i32 (- (JR.i32 (+ (JR.send _allBinaryLayer jm_getYP_0) (JR.send _allBinaryLayer jm_getHalfHeight_0))) (JR.i32 (+ (JR.send _ownerLayerInterface jm_getYP_0) (JR.send _ownerLayerInterface jm_getHalfHeight_0))))))
        (set! _mathUtil (MathUtil.jm_getInstance_0))
        (set! _totalDistance (JR.i32 (+ (JR.send _mathUtil jm_abs_1 _xTotalDistance) (JR.send _mathUtil jm_abs_1 _yTotalDistance))))
        (jreturn _totalDistance))))))
(define (FlockingAI.jclassValue) FlockingAI%)
(JR.registerType "FlockingAI" FlockingAI%)

(JR.registerClass! FlockingAI% BasicAI% #f)

(define (FlockingAI.jinit_3 this _hashtable _ownerLayerInterface _gameInput)
  (BasicAI.jinit_2 this _ownerLayerInterface _gameInput)
    
    (let ([_allowedDistance JR.null])
      (let/ec jreturn
        (void)
        (set! _allowedDistance (JR.send _hashtable jm_get_1 (BasePatrolAI.jstatic_MAX_DISTANCE)))
        (JR.set-field! f_allowedDistance this (JR.i32 (JR.toIntegral _allowedDistance))))))
(define (FlockingAI.jnew_3 _hashtable _ownerLayerInterface _gameInput)
  (JR.clinitChain BasicAI%)
  (define this (new FlockingAI% [jclass "FlockingAI"]))
  (FlockingAI.jinit_3 this _hashtable _ownerLayerInterface _gameInput)
  this)



