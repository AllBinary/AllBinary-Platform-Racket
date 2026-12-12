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
;; package org.allbinary.game

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../org/allbinary/business/advertisement/GameAdStateBase.rkt"
  "../../../org/allbinary/input/event/VirtualKeyboardEventListenerInterface.rkt")
(lazy-require ["../../../org/allbinary/input/event/VirtualKeyboardEventHandler.rkt" (VirtualKeyboardEventHandler.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../org/allbinary/business/advertisement/GameAdStateBase.rkt"))
(provide (all-from-out "../../../org/allbinary/input/event/VirtualKeyboardEventListenerInterface.rkt"))

(define GameAdState%
  (class GameAdStateBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.GameAdState")
    (define/public (jm_onVirtualKeyboardEvent_1 _virtualKeyboardEvent)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_onEvent_1 _eventObject)
    (let ()
      (let/ec jreturn
        (super jm_onEvent_1 _eventObject))))))
(define (GameAdState.jclassValue) GameAdState%)
(JR.registerType "GameAdState" GameAdState%)

(JR.registerClass! GameAdState% GameAdStateBase% #f)

(define (GameAdState.jinit_1 this _adConfiguration)
  (GameAdStateBase.jinit_1 this _adConfiguration)
    (let ()
      (let/ec jreturn
        (void)
        (JR.send (VirtualKeyboardEventHandler.jm_getInstance_0) jm_addListenerInterface_1 this))))
(define (GameAdState.jnew_1 _adConfiguration)
  (JR.clinitChain GameAdStateBase%)
  (define this (new GameAdState% [jclass "GameAdState"]))
  (GameAdState.jinit_1 this _adConfiguration)
  this)



