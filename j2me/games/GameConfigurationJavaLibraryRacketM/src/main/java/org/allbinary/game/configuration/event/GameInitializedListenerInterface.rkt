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
;; package org.allbinary.game.configuration.event

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/logic/util/event/EventListenerInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/logic/util/event/EventListenerInterface.rkt"))

(define GameInitializedListenerInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.configuration.event.GameInitializedListenerInterface")
    (define/public (jm_onGameInitialized_1 _gameInitializedEvent)
      (raise (JR.newException "AbstractMethodError" "onGameInitialized")))))
(define (GameInitializedListenerInterface.jclassValue) GameInitializedListenerInterface%)
(JR.registerType "GameInitializedListenerInterface" GameInitializedListenerInterface%)

(define (GameInitializedListenerInterface.jinit_0 this)
  (void))
(define (GameInitializedListenerInterface.jnew_0)
  (define this (new GameInitializedListenerInterface% [jclass "GameInitializedListenerInterface"]))
  (GameInitializedListenerInterface.jinit_0 this)
  this)



