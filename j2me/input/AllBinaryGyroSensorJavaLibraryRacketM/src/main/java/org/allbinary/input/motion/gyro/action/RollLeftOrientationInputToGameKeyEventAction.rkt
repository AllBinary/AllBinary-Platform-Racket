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
;; package org.allbinary.input.motion.gyro.action

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/game/input/motion/action/GameKeyCompleteMotionGestureInputEvent.rkt")
(lazy-require ["../../../../../../org/allbinary/game/input/PlatformInputMappingFactory.rkt" (PlatformInputMappingFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/input/gyro/OrientationMotionGestureFactory.rkt" (OrientationMotionGestureFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/game/input/motion/action/GameKeyCompleteMotionGestureInputEvent.rkt"))

(define RollLeftOrientationInputToGameKeyEventAction%
  (class GameKeyCompleteMotionGestureInputEvent%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.gyro.action.RollLeftOrientationInputToGameKeyEventAction")))
(define (RollLeftOrientationInputToGameKeyEventAction.jclassValue) RollLeftOrientationInputToGameKeyEventAction%)
(JR.registerType "RollLeftOrientationInputToGameKeyEventAction" RollLeftOrientationInputToGameKeyEventAction%)

(JR.registerClass! RollLeftOrientationInputToGameKeyEventAction% GameKeyCompleteMotionGestureInputEvent% #f)

(define RollLeftOrientationInputToGameKeyEventAction.jcell_instance 'jnone)
(define (RollLeftOrientationInputToGameKeyEventAction.jstatic_instance)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%)
  (when (eq? RollLeftOrientationInputToGameKeyEventAction.jcell_instance 'jnone) (set! RollLeftOrientationInputToGameKeyEventAction.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  RollLeftOrientationInputToGameKeyEventAction.jcell_instance)
(define (RollLeftOrientationInputToGameKeyEventAction.jsetstatic_instance value)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%) (set! RollLeftOrientationInputToGameKeyEventAction.jcell_instance value))

(define (RollLeftOrientationInputToGameKeyEventAction.jinit_0 this)
  (GameKeyCompleteMotionGestureInputEvent.jinit_3 this "Roll Left Action" (JR.get-field f_ROLL_LEFT (OrientationMotionGestureFactory.jm_getInstance_0)) (JR.send (JR.send (PlatformInputMappingFactory.jm_getInstance_0) jm_getPersistentInputMappingInstance_0) jm_getInputMapping_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (RollLeftOrientationInputToGameKeyEventAction.jnew_0)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%)
  (define this (new RollLeftOrientationInputToGameKeyEventAction% [jclass "RollLeftOrientationInputToGameKeyEventAction"]))
  (RollLeftOrientationInputToGameKeyEventAction.jinit_0 this)
  this)

(define (RollLeftOrientationInputToGameKeyEventAction.jm_getInstance_0)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%)
    (let ()
      (let/ec jreturn
        (when (eq? (RollLeftOrientationInputToGameKeyEventAction.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! RollLeftOrientationInputToGameKeyEventAction.jcell_instance (RollLeftOrientationInputToGameKeyEventAction.jnew_0))))
        (jreturn (RollLeftOrientationInputToGameKeyEventAction.jstatic_instance)))))



