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

(define DiagonalUpRightTouchInputToGameKeyEventAction%
  (class GameKeyCompleteMotionGestureInputEvent%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.touch.action.DiagonalUpRightTouchInputToGameKeyEventAction")))
(define (DiagonalUpRightTouchInputToGameKeyEventAction.jclassValue) DiagonalUpRightTouchInputToGameKeyEventAction%)
(JR.registerType "DiagonalUpRightTouchInputToGameKeyEventAction" DiagonalUpRightTouchInputToGameKeyEventAction%)

(JR.registerClass! DiagonalUpRightTouchInputToGameKeyEventAction% GameKeyCompleteMotionGestureInputEvent% #f)

(define DiagonalUpRightTouchInputToGameKeyEventAction.jcell_instance 'jnone)
(define (DiagonalUpRightTouchInputToGameKeyEventAction.jstatic_instance)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%)
  (when (eq? DiagonalUpRightTouchInputToGameKeyEventAction.jcell_instance 'jnone) (set! DiagonalUpRightTouchInputToGameKeyEventAction.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  DiagonalUpRightTouchInputToGameKeyEventAction.jcell_instance)
(define (DiagonalUpRightTouchInputToGameKeyEventAction.jsetstatic_instance value)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%) (set! DiagonalUpRightTouchInputToGameKeyEventAction.jcell_instance value))

(define (DiagonalUpRightTouchInputToGameKeyEventAction.jinit_0 this)
  (GameKeyCompleteMotionGestureInputEvent.jinit_3 this "Diagonal Up Right Action" (JR.get-field f_DIAGONAL_UP_RIGHT (TouchMotionGestureFactory.jm_getInstance_0)) (JR.send (JR.send (PlatformInputMappingFactory.jm_getInstance_0) jm_getPersistentInputMappingInstance_0) jm_getInputMapping_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (DiagonalUpRightTouchInputToGameKeyEventAction.jnew_0)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%)
  (define this (new DiagonalUpRightTouchInputToGameKeyEventAction% [jclass "DiagonalUpRightTouchInputToGameKeyEventAction"]))
  (DiagonalUpRightTouchInputToGameKeyEventAction.jinit_0 this)
  this)

(define (DiagonalUpRightTouchInputToGameKeyEventAction.jm_getInstance_0)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%)
    (let ()
      (let/ec jreturn
        (when (eq? (DiagonalUpRightTouchInputToGameKeyEventAction.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! DiagonalUpRightTouchInputToGameKeyEventAction.jcell_instance (DiagonalUpRightTouchInputToGameKeyEventAction.jnew_0))))
        (jreturn (DiagonalUpRightTouchInputToGameKeyEventAction.jstatic_instance)))))



