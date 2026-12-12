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
;; package org.allbinary.input.motion.trackball.action

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/game/input/motion/action/GameKeyCompleteMotionGestureInputEvent.rkt")
(lazy-require ["../../../../../../org/allbinary/game/input/PlatformInputMappingFactory.rkt" (PlatformInputMappingFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/input/motion/gesture/TrackballMotionGestureFactory.rkt" (TrackballMotionGestureFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/game/input/motion/action/GameKeyCompleteMotionGestureInputEvent.rkt"))

(define RightTrackballInputToGameKeyEventAction%
  (class GameKeyCompleteMotionGestureInputEvent%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.trackball.action.RightTrackballInputToGameKeyEventAction")))
(define (RightTrackballInputToGameKeyEventAction.jclassValue) RightTrackballInputToGameKeyEventAction%)
(JR.registerType "RightTrackballInputToGameKeyEventAction" RightTrackballInputToGameKeyEventAction%)

(JR.registerClass! RightTrackballInputToGameKeyEventAction% GameKeyCompleteMotionGestureInputEvent% #f)

(define RightTrackballInputToGameKeyEventAction.jcell_instance 'jnone)
(define (RightTrackballInputToGameKeyEventAction.jstatic_instance)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%)
  (when (eq? RightTrackballInputToGameKeyEventAction.jcell_instance 'jnone) (set! RightTrackballInputToGameKeyEventAction.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  RightTrackballInputToGameKeyEventAction.jcell_instance)
(define (RightTrackballInputToGameKeyEventAction.jsetstatic_instance value)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%) (set! RightTrackballInputToGameKeyEventAction.jcell_instance value))

(define (RightTrackballInputToGameKeyEventAction.jinit_0 this)
  (GameKeyCompleteMotionGestureInputEvent.jinit_3 this "Right Action" (JR.get-field f_RIGHT (TrackballMotionGestureFactory.jm_getInstance_0)) (JR.send (JR.send (PlatformInputMappingFactory.jm_getInstance_0) jm_getPersistentInputMappingInstance_0) jm_getInputMapping_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (RightTrackballInputToGameKeyEventAction.jnew_0)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%)
  (define this (new RightTrackballInputToGameKeyEventAction% [jclass "RightTrackballInputToGameKeyEventAction"]))
  (RightTrackballInputToGameKeyEventAction.jinit_0 this)
  this)

(define (RightTrackballInputToGameKeyEventAction.jm_getInstance_0)
  (JR.clinitChain GameKeyCompleteMotionGestureInputEvent%)
    (let ()
      (let/ec jreturn
        (when (eq? (RightTrackballInputToGameKeyEventAction.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! RightTrackballInputToGameKeyEventAction.jcell_instance (RightTrackballInputToGameKeyEventAction.jnew_0))))
        (jreturn (RightTrackballInputToGameKeyEventAction.jstatic_instance)))))



