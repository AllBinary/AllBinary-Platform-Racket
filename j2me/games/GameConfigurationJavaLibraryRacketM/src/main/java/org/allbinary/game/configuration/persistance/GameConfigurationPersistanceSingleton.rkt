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
;; package org.allbinary.game.configuration.persistance

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./KeyValuePersistance.rkt")
(lazy-require ["./GamePersistanceStrings.rkt" (GamePersistanceStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./KeyValuePersistance.rkt"))

(define GameConfigurationPersistanceSingleton%
  (class KeyValuePersistance%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.configuration.persistance.GameConfigurationPersistanceSingleton")))
(define (GameConfigurationPersistanceSingleton.jclassValue) GameConfigurationPersistanceSingleton%)
(JR.registerType "GameConfigurationPersistanceSingleton" GameConfigurationPersistanceSingleton%)

(JR.registerClass! GameConfigurationPersistanceSingleton% KeyValuePersistance% #f)

(define GameConfigurationPersistanceSingleton.jcell_GAME_PERSISTANCE 'jnone)
(define (GameConfigurationPersistanceSingleton.jstatic_GAME_PERSISTANCE)
  (JR.clinitChain KeyValuePersistance%)
  (when (eq? GameConfigurationPersistanceSingleton.jcell_GAME_PERSISTANCE 'jnone) (set! GameConfigurationPersistanceSingleton.jcell_GAME_PERSISTANCE (GameConfigurationPersistanceSingleton.jnew_0)))
  GameConfigurationPersistanceSingleton.jcell_GAME_PERSISTANCE)
(define (GameConfigurationPersistanceSingleton.jsetstatic_GAME_PERSISTANCE value)
  (JR.clinitChain KeyValuePersistance%) (set! GameConfigurationPersistanceSingleton.jcell_GAME_PERSISTANCE value))

(define (GameConfigurationPersistanceSingleton.jinit_0 this)
  (KeyValuePersistance.jinit_1 this (JR.get-field f_SAVED_GAME_CONFIGURATION_RECORD_ID (GamePersistanceStrings.jm_getInstance_0)))
    (let ()
      (let/ec jreturn
        (void))))
(define (GameConfigurationPersistanceSingleton.jnew_0)
  (JR.clinitChain KeyValuePersistance%)
  (define this (new GameConfigurationPersistanceSingleton% [jclass "GameConfigurationPersistanceSingleton"]))
  (GameConfigurationPersistanceSingleton.jinit_0 this)
  this)

(define (GameConfigurationPersistanceSingleton.jm_getInstance_0)
  (JR.clinitChain KeyValuePersistance%)
    (let ()
      (let/ec jreturn
        (jreturn (GameConfigurationPersistanceSingleton.jstatic_GAME_PERSISTANCE)))))



