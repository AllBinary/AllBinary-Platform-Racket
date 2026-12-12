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
;; package org.allbinary.game.midlet

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt"))

(define GameMidletEventHandler%
  (class BasicEventHandler%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.midlet.GameMidletEventHandler")
    (define/override (jm_process_2 _eventObject _eventListenerInterface)
    (let ([_gameMidletEventListener JR.null])
      (let/ec jreturn
        (set! _gameMidletEventListener _eventListenerInterface)
        (JR.send _gameMidletEventListener jm_onGameEnd_1 _eventObject))))))
(define (GameMidletEventHandler.jclassValue) GameMidletEventHandler%)
(JR.registerType "GameMidletEventHandler" GameMidletEventHandler%)

(JR.registerClass! GameMidletEventHandler% BasicEventHandler% #f)

(define GameMidletEventHandler.jcell_gameKeyEventHandler 'jnone)
(define (GameMidletEventHandler.jstatic_gameKeyEventHandler)
  (JR.clinitChain BasicEventHandler%)
  (when (eq? GameMidletEventHandler.jcell_gameKeyEventHandler 'jnone) (set! GameMidletEventHandler.jcell_gameKeyEventHandler (GameMidletEventHandler.jnew_0)))
  GameMidletEventHandler.jcell_gameKeyEventHandler)
(define (GameMidletEventHandler.jsetstatic_gameKeyEventHandler value)
  (JR.clinitChain BasicEventHandler%) (set! GameMidletEventHandler.jcell_gameKeyEventHandler value))

(define (GameMidletEventHandler.jinit_0 this)
  (BasicEventHandler.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (GameMidletEventHandler.jnew_0)
  (JR.clinitChain BasicEventHandler%)
  (define this (new GameMidletEventHandler% [jclass "GameMidletEventHandler"]))
  (GameMidletEventHandler.jinit_0 this)
  this)

(define (GameMidletEventHandler.jm_getInstance_0)
  (JR.clinitChain BasicEventHandler%)
    (let ()
      (let/ec jreturn
        (jreturn (GameMidletEventHandler.jstatic_gameKeyEventHandler)))))



