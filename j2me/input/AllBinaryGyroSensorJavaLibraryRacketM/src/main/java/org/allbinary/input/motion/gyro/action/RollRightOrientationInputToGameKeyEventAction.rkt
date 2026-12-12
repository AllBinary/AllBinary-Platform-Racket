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

(define RollRightOrientationInputToGameKeyEventAction%
  (class GameKeyCompleteMotionGestureInputEvent%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.gyro.action.RollRightOrientationInputToGameKeyEventAction")))
(define (RollRightOrientationInputToGameKeyEventAction.jclassValue) RollRightOrientationInputToGameKeyEventAction%)
(JR.registerType "RollRightOrientationInputToGameKeyEventAction" RollRightOrientationInputToGameKeyEventAction%)

(JR.registerClass! RollRightOrientationInputToGameKeyEventAction% GameKeyCompleteMotionGestureInputEvent% #f)

(define RollRightOrientationInputToGameKeyEventAction.jcell_instance 'jnone)
(define (RollRightOrientationInputToGameKeyEventAction.jstatic_instance)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%)
  (when (eq? RollRightOrientationInputToGameKeyEventAction.jcell_instance 'jnone) (set! RollRightOrientationInputToGameKeyEventAction.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  RollRightOrientationInputToGameKeyEventAction.jcell_instance)
(define (RollRightOrientationInputToGameKeyEventAction.jsetstatic_instance value)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%) (set! RollRightOrientationInputToGameKeyEventAction.jcell_instance value))

(define (RollRightOrientationInputToGameKeyEventAction.jinit_0 this)
  (GameKeyCompleteMotionGestureInputEvent.jinit_3 this "Roll Right Action" (JR.get-field f_ROLL_RIGHT (OrientationMotionGestureFactory.jm_getInstance_0)) (JR.send (JR.send (PlatformInputMappingFactory.jm_getInstance_0) jm_getPersistentInputMappingInstance_0) jm_getInputMapping_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (RollRightOrientationInputToGameKeyEventAction.jnew_0)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%)
  (define this (new RollRightOrientationInputToGameKeyEventAction% [jclass "RollRightOrientationInputToGameKeyEventAction"]))
  (RollRightOrientationInputToGameKeyEventAction.jinit_0 this)
  this)

(define (RollRightOrientationInputToGameKeyEventAction.jm_getInstance_0)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%)
    (let ()
      (let/ec jreturn
        (when (eq? (RollRightOrientationInputToGameKeyEventAction.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! RollRightOrientationInputToGameKeyEventAction.jcell_instance (RollRightOrientationInputToGameKeyEventAction.jnew_0))))
        (jreturn (RollRightOrientationInputToGameKeyEventAction.jstatic_instance)))))



