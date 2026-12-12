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
;; package org.allbinary.game.ag.layer.hud.basic.notification

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../org/allbinary/game/graphics/hud/BasicHud.rkt"
  "../../../../../../../../org/allbinary/game/layer/hud/event/GameNotificationListenerInterface.rkt"
  "../../../../../../../../java/lang/Integer.rkt"
  "../../../../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../../../../org/allbinary/game/graphics/hud/BasicHudFactory.rkt" (BasicHudFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/ForcedLogUtil.rkt" (ForcedLogUtil.jm_log_2)])
(lazy-require ["../../../../../../../../org/allbinary/logic/util/event/EventStrings.rkt" (EventStrings.jm_getInstance_0)])
(lazy-require ["./GameNotification.rkt" (GameNotification.jstatic_NULL_GAME_NOTIFICATION_EVENT)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/game/graphics/hud/BasicHud.rkt"))
(provide (all-from-out "../../../../../../../../org/allbinary/game/layer/hud/event/GameNotificationListenerInterface.rkt"))

(define GameNotificationHud%
  (class BasicHud%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.layer.hud.basic.notification.GameNotificationHud")
    (field [f_METHOD_NAME JR.null])
    (field [f_lastGameNotificationEvent JR.null])
    (define/override (jm_onEvent_1 _eventObject)
    (let ()
      (let/ec jreturn
        (ForcedLogUtil.jm_log_2 (JR.get-field f_PERFORMANCE_MESSAGE (EventStrings.jm_getInstance_0)) this))))
    (define/public (jm_onGameNotificationEvent_1 _gameNotificationEvent)
    (let ()
      (let/ec jreturn
        (when (not (eq? (JR.get-field f_lastGameNotificationEvent this) _gameNotificationEvent))
            (begin
            (JR.set-field! f_lastGameNotificationEvent this _gameNotificationEvent)
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _gameNotificationEvent jm_getString_0) this (JR.get-field f_METHOD_NAME this))))
        (JR.send this jm_add_4 (JR.send _gameNotificationEvent jm_getString_0) (JR.send _gameNotificationEvent jm_getSeconds_0) (JR.send _gameNotificationEvent jm_getBasicColorP_0) (JR.send _gameNotificationEvent jm_getPermanent_0)))))
    (define/public (jm_add_4 _string _seconds _basicColor _permanent)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_processTick_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_clear_0)
    (let ()
      (let/ec jreturn (void))))))
(define (GameNotificationHud.jclassValue) GameNotificationHud%)
(JR.registerType "GameNotificationHud" GameNotificationHud%)

(JR.registerClass! GameNotificationHud% BasicHud% #f)

(define GameNotificationHud.jcell_NULL_GAME_NOTIFICATION 'jnone)
(define (GameNotificationHud.jstatic_NULL_GAME_NOTIFICATION)
  (JR.clinitChain BasicHud%)
  (when (eq? GameNotificationHud.jcell_NULL_GAME_NOTIFICATION 'jnone) (set! GameNotificationHud.jcell_NULL_GAME_NOTIFICATION (GameNotificationHud.jnew_4 (JR.get-field f_TOPCENTER (BasicHudFactory.jm_getInstance_0)) (JR.get-field f_HORIZONTAL (BasicHudFactory.jm_getInstance_0)) 0 (JR.get-field f_RED (BasicColorFactory.jm_getInstance_0)))))
  GameNotificationHud.jcell_NULL_GAME_NOTIFICATION)
(define (GameNotificationHud.jsetstatic_NULL_GAME_NOTIFICATION value)
  (JR.clinitChain BasicHud%) (set! GameNotificationHud.jcell_NULL_GAME_NOTIFICATION value))

(define (GameNotificationHud.jinit_4 this _location _direction _bufferZone _basicColor)
  (BasicHud.jinit_4 this _location _direction _bufferZone _basicColor)
    (JR.set-field! f_METHOD_NAME this "onGameNotificationEvent")
    (JR.set-field! f_lastGameNotificationEvent this (GameNotification.jstatic_NULL_GAME_NOTIFICATION_EVENT))
    (let ()
      (let/ec jreturn
        (void))))
(define (GameNotificationHud.jnew_4 _location _direction _bufferZone _basicColor)
  (JR.clinitChain BasicHud%)
  (define this (new GameNotificationHud% [jclass "GameNotificationHud"]))
  (GameNotificationHud.jinit_4 this _location _direction _bufferZone _basicColor)
  this)



