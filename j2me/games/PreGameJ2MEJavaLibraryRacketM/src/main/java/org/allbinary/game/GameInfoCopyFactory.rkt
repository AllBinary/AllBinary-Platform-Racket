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
  "../../../allbinary_java.rkt")
(lazy-require ["./GameInfo.rkt" (GameInfo.jnew_5)])
(provide (all-defined-out))

(define GameInfoCopyFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.GameInfoCopyFactory")))
(define (GameInfoCopyFactory.jclassValue) GameInfoCopyFactory%)
(JR.registerType "GameInfoCopyFactory" GameInfoCopyFactory%)

(define (GameInfoCopyFactory.jinit_0 this)
  (void))
(define (GameInfoCopyFactory.jnew_0)
  (define this (new GameInfoCopyFactory% [jclass "GameInfoCopyFactory"]))
  (GameInfoCopyFactory.jinit_0 this)
  this)

(define (GameInfoCopyFactory.jm_getInstanceMaxLevel_2 _gameInfo _maxLevel)
    (let ()
      (let/ec jreturn
        (jreturn (GameInfo.jnew_5 (JR.send _gameInfo jm_getGameType_0) (JR.send _gameInfo jm_getGameMode_0) (JR.send _gameInfo jm_getPlayerType_0) _maxLevel (JR.send _gameInfo jm_getCurrentLevel_0))))))

(define (GameInfoCopyFactory.jm_getInstance_1 _gameInfo)
    (let ()
      (let/ec jreturn
        (jreturn (GameInfo.jnew_5 (JR.send _gameInfo jm_getGameType_0) (JR.send _gameInfo jm_getGameMode_0) (JR.send _gameInfo jm_getPlayerType_0) (JR.send _gameInfo jm_getHighestLevel_0) (JR.send _gameInfo jm_getCurrentLevel_0))))))



