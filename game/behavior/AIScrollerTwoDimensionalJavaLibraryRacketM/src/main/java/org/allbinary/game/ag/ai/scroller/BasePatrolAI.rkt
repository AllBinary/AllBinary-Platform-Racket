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
(lazy-require ["../../../../../../javax/microedition/lcdui/Canvas.rkt" (Canvas.jstatic_LEFT Canvas.jstatic_RIGHT)])
(lazy-require ["../../../../../../org/allbinary/logic/math/MathUtil.rkt" (MathUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/game/ai/BasicAI.rkt"))

(define BasePatrolAI%
  (class BasicAI%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.ai.scroller.BasePatrolAI")
    (field [f_maxDistance JR.null])
    (field [f_currentDistance 0])
    (field [f_xTotalDistance 0])
    (field [f_lastKeyDirection 0])
    (field [f_keyDirection 0])
    (define/public (jm_update_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_updateTotalDistance_0)
        (JR.send this jm_changeDirectionIfReachedPacingAreaMax_0))))
    (define/public (jm_updateTotalDistance_0)
    (let ([_velocityInterfaceCompositeInterface JR.null][_velocityProperties JR.null])
      (let/ec jreturn
        (set! _velocityInterfaceCompositeInterface (JR.send this jm_getOwnerLayerInterface_0))
        (set! _velocityProperties (JR.send _velocityInterfaceCompositeInterface jm_getVelocityProperties_0))
        (JR.update! (JR.get-field f_xTotalDistance this) jold (JR.i32 (+ jold (JR.send (JR.send _velocityProperties jm_getVelocityXBasicDecimalP_0) jm_getScaled_0)))))))
    (define/public (jm_changeDirectionIfReachedPacingAreaMax_0)
    (let ([_mathUtil JR.null][_totalDistance JR.null])
      (let/ec jreturn
        (set! _mathUtil (MathUtil.jm_getInstance_0))
        (set! _totalDistance (JR.send _mathUtil jm_abs_1 (JR.get-field f_xTotalDistance this)))
        (when (> _totalDistance (JR.get-field f_currentDistance this))
            (begin
            (JR.send this jm_nextDirection_0))))))
    (define/public (jm_nextDirection_0)
    (let ()
      (let/ec jreturn
        (if (= (JR.get-field f_lastKeyDirection this) (Canvas.jstatic_LEFT))
            (begin
            (JR.set-field! f_keyDirection this (Canvas.jstatic_RIGHT))
            (JR.set-field! f_lastKeyDirection this (JR.get-field f_keyDirection this))
            (JR.set-field! f_xTotalDistance this 0))
            (when (= (JR.get-field f_lastKeyDirection this) (Canvas.jstatic_RIGHT))
            (begin
            (JR.set-field! f_keyDirection this (Canvas.jstatic_LEFT))
            (JR.set-field! f_lastKeyDirection this (JR.get-field f_keyDirection this))
            (JR.set-field! f_xTotalDistance this 0)))))))
    (define/public (jm_disable_0)
    (let ()
      (let/ec jreturn (void))))))
(define (BasePatrolAI.jclassValue) BasePatrolAI%)
(JR.registerType "BasePatrolAI" BasePatrolAI%)

(JR.registerClass! BasePatrolAI% BasicAI% #f)

(define BasePatrolAI.jcell_MAX_DISTANCE 'jnone)
(define (BasePatrolAI.jstatic_MAX_DISTANCE)
  (JR.clinitChain BasicAI%)
  (when (eq? BasePatrolAI.jcell_MAX_DISTANCE 'jnone) (set! BasePatrolAI.jcell_MAX_DISTANCE (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 2)))
  BasePatrolAI.jcell_MAX_DISTANCE)
(define (BasePatrolAI.jsetstatic_MAX_DISTANCE value)
  (JR.clinitChain BasicAI%) (set! BasePatrolAI.jcell_MAX_DISTANCE value))

(define BasePatrolAI.jcell_DIRECTION_ARRAY 'jnone)
(define (BasePatrolAI.jstatic_DIRECTION_ARRAY)
  (JR.clinitChain BasicAI%)
  (when (eq? BasePatrolAI.jcell_DIRECTION_ARRAY 'jnone) (set! BasePatrolAI.jcell_DIRECTION_ARRAY (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 3)))
  BasePatrolAI.jcell_DIRECTION_ARRAY)
(define (BasePatrolAI.jsetstatic_DIRECTION_ARRAY value)
  (JR.clinitChain BasicAI%) (set! BasePatrolAI.jcell_DIRECTION_ARRAY value))

(define BasePatrolAI.jcell_FIRING_DISTANCE 'jnone)
(define (BasePatrolAI.jstatic_FIRING_DISTANCE)
  (JR.clinitChain BasicAI%)
  (when (eq? BasePatrolAI.jcell_FIRING_DISTANCE 'jnone) (set! BasePatrolAI.jcell_FIRING_DISTANCE (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 4)))
  BasePatrolAI.jcell_FIRING_DISTANCE)
(define (BasePatrolAI.jsetstatic_FIRING_DISTANCE value)
  (JR.clinitChain BasicAI%) (set! BasePatrolAI.jcell_FIRING_DISTANCE value))

(define BasePatrolAI.jcell_SPEED 'jnone)
(define (BasePatrolAI.jstatic_SPEED)
  (JR.clinitChain BasicAI%)
  (when (eq? BasePatrolAI.jcell_SPEED 'jnone) (set! BasePatrolAI.jcell_SPEED (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 5)))
  BasePatrolAI.jcell_SPEED)
(define (BasePatrolAI.jsetstatic_SPEED value)
  (JR.clinitChain BasicAI%) (set! BasePatrolAI.jcell_SPEED value))

(define (BasePatrolAI.jinit_3 this _hashtable _ownerLayerInterface _gameInput)
  (BasicAI.jinit_2 this _ownerLayerInterface _gameInput)
    
    
    
    (set-field! f_lastKeyDirection this (Canvas.jstatic_RIGHT))
    (set-field! f_keyDirection this (Canvas.jstatic_RIGHT))
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_maxDistance this (JR.send _hashtable jm_get_1 (BasePatrolAI.jstatic_MAX_DISTANCE)))
        (JR.set-field! f_currentDistance this (JR.i32 (JR.toIntegral (JR.get-field f_maxDistance this)))))))
(define (BasePatrolAI.jnew_3 _hashtable _ownerLayerInterface _gameInput)
  (JR.clinitChain BasicAI%)
  (define this (new BasePatrolAI% [jclass "BasePatrolAI"]))
  (BasePatrolAI.jinit_3 this _hashtable _ownerLayerInterface _gameInput)
  this)



