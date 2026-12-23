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
;; package org.allbinary.logic.communication.log.config.type

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jnew_0 LogConfigTypeFactory.jstatic_instance)])
(lazy-require ["./LogConfigType.rkt" (LogConfigType.jnew_2)])
(provide (all-defined-out))

(define LogConfigTypeFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory")
    (field [f_NO_DESCRIPTION JR.null])
    (field [f_INIT_SERVER JR.null])
    (field [f_LOBBY_SERVER JR.null])
    (field [f_GAME_SERVER JR.null])
    (field [f_GAME_SIMULATOR JR.null])
    (field [f_CUSTOM_TYPES JR.null])))
(define (LogConfigTypeFactory.jclassValue) LogConfigTypeFactory%)
(JR.registerType "LogConfigTypeFactory" LogConfigTypeFactory%)

(define LogConfigTypeFactory.jcell_instance 'jnone)
(define (LogConfigTypeFactory.jstatic_instance)
  (when (eq? LogConfigTypeFactory.jcell_instance 'jnone) (set! LogConfigTypeFactory.jcell_instance (LogConfigTypeFactory.jnew_0)))
  LogConfigTypeFactory.jcell_instance)
(define (LogConfigTypeFactory.jsetstatic_instance value) (set! LogConfigTypeFactory.jcell_instance value))

(define (LogConfigTypeFactory.jinit_0 this)
    (set-field! f_NO_DESCRIPTION this "No Description")
    (set-field! f_INIT_SERVER this (LogConfigType.jnew_2 "Init Server" (JR.get-field f_NO_DESCRIPTION this)))
    (set-field! f_LOBBY_SERVER this (LogConfigType.jnew_2 "Lobby Server" (JR.get-field f_NO_DESCRIPTION this)))
    (set-field! f_GAME_SERVER this (LogConfigType.jnew_2 "Game Server" (JR.get-field f_NO_DESCRIPTION this)))
    (set-field! f_GAME_SIMULATOR this (LogConfigType.jnew_2 "Game Simulator" (JR.get-field f_NO_DESCRIPTION this)))
    (set-field! f_CUSTOM_TYPES this (LogConfigType.jnew_2 "Custom Types" (JR.get-field f_NO_DESCRIPTION this)))
    (let ()
      (let/ec jreturn
        (JR.send (LogConfigTypes.jstatic_LOGGING) jm_add_1 (JR.get-field f_INIT_SERVER this)))))
(define (LogConfigTypeFactory.jnew_0)
  (define this (new LogConfigTypeFactory% [jclass "LogConfigTypeFactory"]))
  (LogConfigTypeFactory.jinit_0 this)
  this)

(define (LogConfigTypeFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (LogConfigTypeFactory.jstatic_instance)))))



