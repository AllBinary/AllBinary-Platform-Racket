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
  "../../../../org/allbinary/logic/util/event/EventListenerInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/logic/util/event/EventListenerInterface.rkt"))

(define GameMidletEventListener%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.midlet.GameMidletEventListener")
    (define/public (jm_onGameEnd_1 _eventObject)
      (raise (JR.newException "AbstractMethodError" "onGameEnd")))))
(define (GameMidletEventListener.jclassValue) GameMidletEventListener%)
(JR.registerType "GameMidletEventListener" GameMidletEventListener%)

(define (GameMidletEventListener.jinit_0 this)
  (void))
(define (GameMidletEventListener.jnew_0)
  (define this (new GameMidletEventListener% [jclass "GameMidletEventListener"]))
  (GameMidletEventListener.jinit_0 this)
  this)



