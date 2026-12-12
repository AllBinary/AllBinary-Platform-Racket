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
;; package org.allbinary.input.motion.touch.action

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/game/input/motion/action/GameKeyCompleteMotionGestureInputEvent.rkt")
(lazy-require ["../../../../../../org/allbinary/game/input/PlatformInputMappingFactory.rkt" (PlatformInputMappingFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory.rkt" (TouchMotionGestureFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/game/input/motion/action/GameKeyCompleteMotionGestureInputEvent.rkt"))

(define RightTouchInputToGameKeyEventAction%
  (class GameKeyCompleteMotionGestureInputEvent%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.touch.action.RightTouchInputToGameKeyEventAction")))
(define (RightTouchInputToGameKeyEventAction.jclassValue) RightTouchInputToGameKeyEventAction%)
(JR.registerType "RightTouchInputToGameKeyEventAction" RightTouchInputToGameKeyEventAction%)

(JR.registerClass! RightTouchInputToGameKeyEventAction% GameKeyCompleteMotionGestureInputEvent% #f)

(define RightTouchInputToGameKeyEventAction.jcell_instance 'jnone)
(define (RightTouchInputToGameKeyEventAction.jstatic_instance)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%)
  (when (eq? RightTouchInputToGameKeyEventAction.jcell_instance 'jnone) (set! RightTouchInputToGameKeyEventAction.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  RightTouchInputToGameKeyEventAction.jcell_instance)
(define (RightTouchInputToGameKeyEventAction.jsetstatic_instance value)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%) (set! RightTouchInputToGameKeyEventAction.jcell_instance value))

(define (RightTouchInputToGameKeyEventAction.jinit_0 this)
  (GameKeyCompleteMotionGestureInputEvent.jinit_3 this "Right Action" (JR.get-field f_RIGHT (TouchMotionGestureFactory.jm_getInstance_0)) (JR.send (JR.send (PlatformInputMappingFactory.jm_getInstance_0) jm_getPersistentInputMappingInstance_0) jm_getInputMapping_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (RightTouchInputToGameKeyEventAction.jnew_0)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%)
  (define this (new RightTouchInputToGameKeyEventAction% [jclass "RightTouchInputToGameKeyEventAction"]))
  (RightTouchInputToGameKeyEventAction.jinit_0 this)
  this)

(define (RightTouchInputToGameKeyEventAction.jm_getInstance_0)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%)
    (let ()
      (let/ec jreturn
        (when (eq? (RightTouchInputToGameKeyEventAction.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! RightTouchInputToGameKeyEventAction.jcell_instance (RightTouchInputToGameKeyEventAction.jnew_0))))
        (jreturn (RightTouchInputToGameKeyEventAction.jstatic_instance)))))



