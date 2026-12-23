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
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/game/input/mapping/PersistentInputMapping.rkt")
(lazy-require ["../../../../org/allbinary/game/configuration/persistance/GamePersistanceStrings.rkt" (GamePersistanceStrings.jm_getInstance_0)])
(lazy-require ["./GameKeyFactory.rkt" (GameKeyFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/game/input/mapping/PersistentInputMapping.rkt"))

(define NormalJ2MEDefaultGameInputMapping%
  (class PersistentInputMapping%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.NormalJ2MEDefaultGameInputMapping")))
(define (NormalJ2MEDefaultGameInputMapping.jclassValue) NormalJ2MEDefaultGameInputMapping%)
(JR.registerType "NormalJ2MEDefaultGameInputMapping" NormalJ2MEDefaultGameInputMapping%)

(JR.registerClass! NormalJ2MEDefaultGameInputMapping% PersistentInputMapping% #f)

(define (NormalJ2MEDefaultGameInputMapping.jinit_0 this)
  (PersistentInputMapping.jinit_1 this (JR.get-field f_DEFAULT_INPUT_MAPPING_RECORD_ID (GamePersistanceStrings.jm_getInstance_0)))
    (let ([_inputToGameKeyMapping JR.null][_gameKeyFactory JR.null])
      (let/ec jreturn
        (void)
        (set! _inputToGameKeyMapping (JR.send this jm_getInputMapping_0))
        (set! _gameKeyFactory (GameKeyFactory.jm_getInstance_0))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_UP _gameKeyFactory) (JR.get-field f_KEY_NUM2 _gameKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_LEFT _gameKeyFactory) (JR.get-field f_KEY_NUM4 _gameKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_RIGHT _gameKeyFactory) (JR.get-field f_KEY_NUM6 _gameKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_DOWN _gameKeyFactory) (JR.get-field f_KEY_NUM8 _gameKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM1 _gameKeyFactory) (JR.get-field f_GAME_A _gameKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM3 _gameKeyFactory) (JR.get-field f_GAME_B _gameKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM7 _gameKeyFactory) (JR.get-field f_GAME_C _gameKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM9 _gameKeyFactory) (JR.get-field f_GAME_D _gameKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_LEVEL_DOWN _gameKeyFactory) (JR.get-field f_LEVEL_DOWN _gameKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_LEVEL_UP _gameKeyFactory) (JR.get-field f_LEVEL_UP _gameKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_UP _gameKeyFactory) (JR.get-field f_UP _gameKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_DOWN _gameKeyFactory) (JR.get-field f_DOWN _gameKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_LEFT _gameKeyFactory) (JR.get-field f_LEFT _gameKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_RIGHT _gameKeyFactory) (JR.get-field f_RIGHT _gameKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_POUND _gameKeyFactory) (JR.get-field f_KEY_POUND _gameKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_STAR _gameKeyFactory) (JR.get-field f_KEY_STAR _gameKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM1 _gameKeyFactory) (JR.get-field f_KEY_NUM1 _gameKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM3 _gameKeyFactory) (JR.get-field f_KEY_NUM3 _gameKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM5 _gameKeyFactory) (JR.get-field f_KEY_NUM5 _gameKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM7 _gameKeyFactory) (JR.get-field f_KEY_NUM7 _gameKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM9 _gameKeyFactory) (JR.get-field f_KEY_NUM9 _gameKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM0 _gameKeyFactory) (JR.get-field f_KEY_NUM0 _gameKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM1 _gameKeyFactory) (JR.get-field f_FIRE _gameKeyFactory)))))
(define (NormalJ2MEDefaultGameInputMapping.jnew_0)
  (JR.clinitChain PersistentInputMapping%)
  (define this (new NormalJ2MEDefaultGameInputMapping% [jclass "NormalJ2MEDefaultGameInputMapping"]))
  (NormalJ2MEDefaultGameInputMapping.jinit_0 this)
  this)



