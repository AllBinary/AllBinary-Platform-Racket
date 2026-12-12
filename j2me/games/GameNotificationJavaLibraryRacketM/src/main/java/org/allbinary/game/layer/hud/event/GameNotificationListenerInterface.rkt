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
;; package org.allbinary.game.layer.hud.event

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/logic/util/event/EventListenerInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/event/EventListenerInterface.rkt"))

(define GameNotificationListenerInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.hud.event.GameNotificationListenerInterface")
    (define/public (jm_onGameNotificationEvent_1 _gameNotificationEvent)
      (raise (JR.newException "AbstractMethodError" "onGameNotificationEvent")))))
(define (GameNotificationListenerInterface.jclassValue) GameNotificationListenerInterface%)
(JR.registerType "GameNotificationListenerInterface" GameNotificationListenerInterface%)

(define (GameNotificationListenerInterface.jinit_0 this)
  (void))
(define (GameNotificationListenerInterface.jnew_0)
  (define this (new GameNotificationListenerInterface% [jclass "GameNotificationListenerInterface"]))
  (GameNotificationListenerInterface.jinit_0 this)
  this)



