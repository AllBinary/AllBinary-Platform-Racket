#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
;; package org.allbinary.game.state

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["./GameStateFactory.rkt" (GameStateFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define RaceGameStateFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.state.RaceGameStateFactory")
    (field [f_START_GAME_STATE JR.null])
    (field [f_YELLOW_LIGHT_GAME_STATE JR.null])
    (field [f_RED_LIGHT_GAME_STATE JR.null])))
(define (RaceGameStateFactory.jclassValue) RaceGameStateFactory%)
(JR.registerType "RaceGameStateFactory" RaceGameStateFactory%)

(define RaceGameStateFactory.jcell_instance 'jnone)
(define (RaceGameStateFactory.jstatic_instance)
  (when (eq? RaceGameStateFactory.jcell_instance 'jnone) (set! RaceGameStateFactory.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  RaceGameStateFactory.jcell_instance)
(define (RaceGameStateFactory.jsetstatic_instance value) (set! RaceGameStateFactory.jcell_instance value))

(define (RaceGameStateFactory.jinit_0 this)
    (set-field! f_START_GAME_STATE this (JR.send (GameStateFactory.jm_getInstance_0) jm_createGameState_1 "START_GAME_STATE"))
    (set-field! f_YELLOW_LIGHT_GAME_STATE this (JR.send (GameStateFactory.jm_getInstance_0) jm_createGameState_1 "YELLOW_LIGHT_GAME_STATE"))
    (set-field! f_RED_LIGHT_GAME_STATE this (JR.send (GameStateFactory.jm_getInstance_0) jm_createGameState_1 "RED_LIGHT_GAME_STATE"))
  (void))
(define (RaceGameStateFactory.jnew_0)
  (define this (new RaceGameStateFactory% [jclass "RaceGameStateFactory"]))
  (RaceGameStateFactory.jinit_0 this)
  this)

(define (RaceGameStateFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (when (eq? (RaceGameStateFactory.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! RaceGameStateFactory.jcell_instance (RaceGameStateFactory.jnew_0))))
        (jreturn (RaceGameStateFactory.jstatic_instance)))))



