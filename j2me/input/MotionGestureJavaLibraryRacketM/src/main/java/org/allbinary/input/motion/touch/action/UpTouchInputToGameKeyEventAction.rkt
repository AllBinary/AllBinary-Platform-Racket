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

(define UpTouchInputToGameKeyEventAction%
  (class GameKeyCompleteMotionGestureInputEvent%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.touch.action.UpTouchInputToGameKeyEventAction")))
(define (UpTouchInputToGameKeyEventAction.jclassValue) UpTouchInputToGameKeyEventAction%)
(JR.registerType "UpTouchInputToGameKeyEventAction" UpTouchInputToGameKeyEventAction%)

(JR.registerClass! UpTouchInputToGameKeyEventAction% GameKeyCompleteMotionGestureInputEvent% #f)

(define UpTouchInputToGameKeyEventAction.jcell_instance 'jnone)
(define (UpTouchInputToGameKeyEventAction.jstatic_instance)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%)
  (when (eq? UpTouchInputToGameKeyEventAction.jcell_instance 'jnone) (set! UpTouchInputToGameKeyEventAction.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  UpTouchInputToGameKeyEventAction.jcell_instance)
(define (UpTouchInputToGameKeyEventAction.jsetstatic_instance value)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%) (set! UpTouchInputToGameKeyEventAction.jcell_instance value))

(define (UpTouchInputToGameKeyEventAction.jinit_0 this)
  (GameKeyCompleteMotionGestureInputEvent.jinit_3 this "Up Action" (JR.get-field f_UP (TouchMotionGestureFactory.jm_getInstance_0)) (JR.send (JR.send (PlatformInputMappingFactory.jm_getInstance_0) jm_getPersistentInputMappingInstance_0) jm_getInputMapping_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (UpTouchInputToGameKeyEventAction.jnew_0)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%)
  (define this (new UpTouchInputToGameKeyEventAction% [jclass "UpTouchInputToGameKeyEventAction"]))
  (UpTouchInputToGameKeyEventAction.jinit_0 this)
  this)

(define (UpTouchInputToGameKeyEventAction.jm_getInstance_0)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%)
    (let ()
      (let/ec jreturn
        (when (eq? (UpTouchInputToGameKeyEventAction.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! UpTouchInputToGameKeyEventAction.jcell_instance (UpTouchInputToGameKeyEventAction.jnew_0))))
        (jreturn (UpTouchInputToGameKeyEventAction.jstatic_instance)))))



