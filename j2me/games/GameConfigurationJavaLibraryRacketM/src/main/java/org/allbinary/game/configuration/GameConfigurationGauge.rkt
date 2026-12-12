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
;; package org.allbinary.game.configuration

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../javax/microedition/lcdui/Gauge.rkt")
(provide (all-defined-out))

(define GameConfigurationGauge%
  (class Gauge%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.configuration.GameConfigurationGauge")))
(define (GameConfigurationGauge.jclassValue) GameConfigurationGauge%)
(JR.registerType "GameConfigurationGauge" GameConfigurationGauge%)

(JR.registerClass! GameConfigurationGauge% Gauge% #f)

(define (GameConfigurationGauge.jinit_1 this _gameConfiguration)
  (Gauge.jinit_4 this (JR.send _gameConfiguration jm_getName_0) (JR.valueCall (JR.send _gameConfiguration jm_isModifiable_0) 'jm_booleanValue_0) (JR.i32 (- (JR.valueCall (JR.send _gameConfiguration jm_getMaxValue_0) 'jm_intValue_0) (JR.valueCall (JR.send _gameConfiguration jm_getMinValue_0) 'jm_intValue_0))) (JR.i32 (- (JR.valueCall (JR.send _gameConfiguration jm_getValue_0) 'jm_intValue_0) (JR.valueCall (JR.send _gameConfiguration jm_getMinValue_0) 'jm_intValue_0))))
    (let ()
      (let/ec jreturn
        (void))))
(define (GameConfigurationGauge.jnew_1 _gameConfiguration)
  (JR.clinitChain Gauge%)
  (define this (new GameConfigurationGauge% [jclass "GameConfigurationGauge"]))
  (GameConfigurationGauge.jinit_1 this _gameConfiguration)
  this)



