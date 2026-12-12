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

(define DiagonalDownRightTouchInputToGameKeyEventAction%
  (class GameKeyCompleteMotionGestureInputEvent%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.touch.action.DiagonalDownRightTouchInputToGameKeyEventAction")))
(define (DiagonalDownRightTouchInputToGameKeyEventAction.jclassValue) DiagonalDownRightTouchInputToGameKeyEventAction%)
(JR.registerType "DiagonalDownRightTouchInputToGameKeyEventAction" DiagonalDownRightTouchInputToGameKeyEventAction%)

(JR.registerClass! DiagonalDownRightTouchInputToGameKeyEventAction% GameKeyCompleteMotionGestureInputEvent% #f)

(define DiagonalDownRightTouchInputToGameKeyEventAction.jcell_instance 'jnone)
(define (DiagonalDownRightTouchInputToGameKeyEventAction.jstatic_instance)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%)
  (when (eq? DiagonalDownRightTouchInputToGameKeyEventAction.jcell_instance 'jnone) (set! DiagonalDownRightTouchInputToGameKeyEventAction.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  DiagonalDownRightTouchInputToGameKeyEventAction.jcell_instance)
(define (DiagonalDownRightTouchInputToGameKeyEventAction.jsetstatic_instance value)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%) (set! DiagonalDownRightTouchInputToGameKeyEventAction.jcell_instance value))

(define (DiagonalDownRightTouchInputToGameKeyEventAction.jinit_0 this)
  (GameKeyCompleteMotionGestureInputEvent.jinit_3 this "Diagonal Down Right Action" (JR.get-field f_DIAGONAL_DOWN_RIGHT (TouchMotionGestureFactory.jm_getInstance_0)) (JR.send (JR.send (PlatformInputMappingFactory.jm_getInstance_0) jm_getPersistentInputMappingInstance_0) jm_getInputMapping_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (DiagonalDownRightTouchInputToGameKeyEventAction.jnew_0)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%)
  (define this (new DiagonalDownRightTouchInputToGameKeyEventAction% [jclass "DiagonalDownRightTouchInputToGameKeyEventAction"]))
  (DiagonalDownRightTouchInputToGameKeyEventAction.jinit_0 this)
  this)

(define (DiagonalDownRightTouchInputToGameKeyEventAction.jm_getInstance_0)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%)
    (let ()
      (let/ec jreturn
        (when (eq? (DiagonalDownRightTouchInputToGameKeyEventAction.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! DiagonalDownRightTouchInputToGameKeyEventAction.jcell_instance (DiagonalDownRightTouchInputToGameKeyEventAction.jnew_0))))
        (jreturn (DiagonalDownRightTouchInputToGameKeyEventAction.jstatic_instance)))))



