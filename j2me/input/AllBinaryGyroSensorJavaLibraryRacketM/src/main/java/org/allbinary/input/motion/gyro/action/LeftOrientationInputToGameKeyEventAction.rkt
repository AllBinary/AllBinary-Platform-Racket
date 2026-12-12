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

(define LeftOrientationInputToGameKeyEventAction%
  (class GameKeyCompleteMotionGestureInputEvent%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.gyro.action.LeftOrientationInputToGameKeyEventAction")))
(define (LeftOrientationInputToGameKeyEventAction.jclassValue) LeftOrientationInputToGameKeyEventAction%)
(JR.registerType "LeftOrientationInputToGameKeyEventAction" LeftOrientationInputToGameKeyEventAction%)

(JR.registerClass! LeftOrientationInputToGameKeyEventAction% GameKeyCompleteMotionGestureInputEvent% #f)

(define LeftOrientationInputToGameKeyEventAction.jcell_instance 'jnone)
(define (LeftOrientationInputToGameKeyEventAction.jstatic_instance)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%)
  (when (eq? LeftOrientationInputToGameKeyEventAction.jcell_instance 'jnone) (set! LeftOrientationInputToGameKeyEventAction.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  LeftOrientationInputToGameKeyEventAction.jcell_instance)
(define (LeftOrientationInputToGameKeyEventAction.jsetstatic_instance value)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%) (set! LeftOrientationInputToGameKeyEventAction.jcell_instance value))

(define (LeftOrientationInputToGameKeyEventAction.jinit_0 this)
  (GameKeyCompleteMotionGestureInputEvent.jinit_3 this "Left Action" (JR.get-field f_LEFT (OrientationMotionGestureFactory.jm_getInstance_0)) (JR.send (JR.send (PlatformInputMappingFactory.jm_getInstance_0) jm_getPersistentInputMappingInstance_0) jm_getInputMapping_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (LeftOrientationInputToGameKeyEventAction.jnew_0)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%)
  (define this (new LeftOrientationInputToGameKeyEventAction% [jclass "LeftOrientationInputToGameKeyEventAction"]))
  (LeftOrientationInputToGameKeyEventAction.jinit_0 this)
  this)

(define (LeftOrientationInputToGameKeyEventAction.jm_getInstance_0)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%)
    (let ()
      (let/ec jreturn
        (when (eq? (LeftOrientationInputToGameKeyEventAction.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! LeftOrientationInputToGameKeyEventAction.jcell_instance (LeftOrientationInputToGameKeyEventAction.jnew_0))))
        (jreturn (LeftOrientationInputToGameKeyEventAction.jstatic_instance)))))



