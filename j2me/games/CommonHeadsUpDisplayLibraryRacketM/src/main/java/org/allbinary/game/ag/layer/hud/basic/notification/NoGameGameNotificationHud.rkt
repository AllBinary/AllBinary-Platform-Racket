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
  "./GameNotificationHud.rkt")
(lazy-require ["../../../../../../../../org/allbinary/game/graphics/hud/BasicHudFactory.rkt" (BasicHudFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./GameNotificationHud.rkt"))

(define NoGameGameNotificationHud%
  (class GameNotificationHud%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.layer.hud.basic.notification.NoGameGameNotificationHud")))
(define (NoGameGameNotificationHud.jclassValue) NoGameGameNotificationHud%)
(JR.registerType "NoGameGameNotificationHud" NoGameGameNotificationHud%)

(JR.registerClass! NoGameGameNotificationHud% GameNotificationHud% #f)

(define (NoGameGameNotificationHud.jinit_0 this)
  (GameNotificationHud.jinit_4 this (JR.get-field f_TOPCENTER (BasicHudFactory.jm_getInstance_0)) (JR.get-field f_HORIZONTAL (BasicHudFactory.jm_getInstance_0)) 2 (JR.get-field f_RED (BasicColorFactory.jm_getInstance_0)))
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_updateMaxWidth this 40)
        (JR.set-field! f_updateMaxHeight this 14))))
(define (NoGameGameNotificationHud.jnew_0)
  (JR.clinitChain GameNotificationHud%)
  (define this (new NoGameGameNotificationHud% [jclass "NoGameGameNotificationHud"]))
  (NoGameGameNotificationHud.jinit_0 this)
  this)



