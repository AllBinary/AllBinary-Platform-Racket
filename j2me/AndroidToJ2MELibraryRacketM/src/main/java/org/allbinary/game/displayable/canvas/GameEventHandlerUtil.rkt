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
;; package org.allbinary.game.displayable.canvas

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/android/input/motion/GameInputMotionEventProcessorFactory.rkt" (GameInputMotionEventProcessorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/input/event/GameKeyEventHandler.rkt" (GameKeyEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler.rkt" (BasicMotionGesturesHandler.jm_getInstance_0)])
(provide (all-defined-out))

(define GameEventHandlerUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.displayable.canvas.GameEventHandlerUtil")))
(define (GameEventHandlerUtil.jclassValue) GameEventHandlerUtil%)
(JR.registerType "GameEventHandlerUtil" GameEventHandlerUtil%)

(define (GameEventHandlerUtil.jinit_0 this)
  (void))
(define (GameEventHandlerUtil.jnew_0)
  (define this (new GameEventHandlerUtil% [jclass "GameEventHandlerUtil"]))
  (GameEventHandlerUtil.jinit_0 this)
  this)

(define (GameEventHandlerUtil.jm_removeAllListeners_0)
    (let ()
      (let/ec jreturn
        (JR.send (BasicMotionGesturesHandler.jm_getInstance_0) jm_removeAllListeners_0)
        (JR.send (GameKeyEventHandler.jm_getInstance_0) jm_removeAllListeners_0)
        (JR.send (GameInputMotionEventProcessorFactory.jm_getInstance_0) jm_addListener_0))))



