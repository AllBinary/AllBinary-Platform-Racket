#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt")
(lazy-require ["../../org/allbinary/game/commands/GameCommandsFactory.rkt" (GameCommandsFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/game/configuration/feature/MultiPlayerGameFeatureFactory.rkt" (MultiPlayerGameFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/system/os/OperatingSystemFactory.rkt" (OperatingSystemFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define PostGameCommandFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.PostGameCommandFactory")
    (define/public (jm_addCommands_1 _canvas)
    (let ([_operatingSystemInterface JR.null][_gameCommandsFactory JR.null])
      (let/ec jreturn
        (set! _operatingSystemInterface (JR.send (OperatingSystemFactory.jm_getInstance_0) jm_getOperatingSystemInstance_0))
        (set! _gameCommandsFactory (GameCommandsFactory.jm_getInstance_0))
        (when (not (JR.send _operatingSystemInterface jm_isOverScan_0))
            (begin
            (JR.send _canvas jm_addCommand_1 (JR.get-field f_TOGGLE_KEYBOARD _gameCommandsFactory))))
        (JR.send (MultiPlayerGameFeatureFactory.jm_getInstance_0) jm_addCommands_1 _canvas))))))
(define (PostGameCommandFactory.jclassValue) PostGameCommandFactory%)
(JR.registerType "PostGameCommandFactory" PostGameCommandFactory%)

(define PostGameCommandFactory.jcell_instance 'jnone)
(define (PostGameCommandFactory.jstatic_instance)
  (when (eq? PostGameCommandFactory.jcell_instance 'jnone) (set! PostGameCommandFactory.jcell_instance (PostGameCommandFactory.jnew_0)))
  PostGameCommandFactory.jcell_instance)
(define (PostGameCommandFactory.jsetstatic_instance value) (set! PostGameCommandFactory.jcell_instance value))

(define (PostGameCommandFactory.jinit_0 this)
  (void))
(define (PostGameCommandFactory.jnew_0)
  (define this (new PostGameCommandFactory% [jclass "PostGameCommandFactory"]))
  (PostGameCommandFactory.jinit_0 this)
  this)

(define (PostGameCommandFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (PostGameCommandFactory.jstatic_instance)))))



