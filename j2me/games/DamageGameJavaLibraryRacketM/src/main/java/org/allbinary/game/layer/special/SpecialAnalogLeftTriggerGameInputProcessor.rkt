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
;; package org.allbinary.game.layer.special

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./SpecialGameInputProcessor.rkt")
(provide (all-defined-out))
(provide (all-from-out "./SpecialGameInputProcessor.rkt"))

(define SpecialAnalogLeftTriggerGameInputProcessor%
  (class SpecialGameInputProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.special.SpecialAnalogLeftTriggerGameInputProcessor")
    (define/override (jm_processAnalog_3 _allbinaryLayerManager _gameKeyEvent _yAnalogValue)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_collidableDestroyableDamageableLayer this) jm_leftTrigger_3 _allbinaryLayerManager _gameKeyEvent _yAnalogValue))))))
(define (SpecialAnalogLeftTriggerGameInputProcessor.jclassValue) SpecialAnalogLeftTriggerGameInputProcessor%)
(JR.registerType "SpecialAnalogLeftTriggerGameInputProcessor" SpecialAnalogLeftTriggerGameInputProcessor%)

(JR.registerClass! SpecialAnalogLeftTriggerGameInputProcessor% SpecialGameInputProcessor% #f)

(define (SpecialAnalogLeftTriggerGameInputProcessor.jinit_1 this _collidableDestroyableDamageableLayer)
  (SpecialGameInputProcessor.jinit_1 this _collidableDestroyableDamageableLayer)
    (let ()
      (let/ec jreturn
        (void))))
(define (SpecialAnalogLeftTriggerGameInputProcessor.jnew_1 _collidableDestroyableDamageableLayer)
  (JR.clinitChain SpecialGameInputProcessor%)
  (define this (new SpecialAnalogLeftTriggerGameInputProcessor% [jclass "SpecialAnalogLeftTriggerGameInputProcessor"]))
  (SpecialAnalogLeftTriggerGameInputProcessor.jinit_1 this _collidableDestroyableDamageableLayer)
  this)



