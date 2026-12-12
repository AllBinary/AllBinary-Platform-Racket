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

(define SpecialAnalogRightGameInputProcessor%
  (class SpecialGameInputProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.special.SpecialAnalogRightGameInputProcessor")
    (define/override (jm_processAnalog_3 _allbinaryLayerManager _gameKeyEvent _xAnalogValue)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_collidableDestroyableDamageableLayer this) jm_rightAnalog_1 _xAnalogValue))))))
(define (SpecialAnalogRightGameInputProcessor.jclassValue) SpecialAnalogRightGameInputProcessor%)
(JR.registerType "SpecialAnalogRightGameInputProcessor" SpecialAnalogRightGameInputProcessor%)

(JR.registerClass! SpecialAnalogRightGameInputProcessor% SpecialGameInputProcessor% #f)

(define (SpecialAnalogRightGameInputProcessor.jinit_1 this _collidableDestroyableDamageableLayer)
  (SpecialGameInputProcessor.jinit_1 this _collidableDestroyableDamageableLayer)
    (let ()
      (let/ec jreturn
        (void))))
(define (SpecialAnalogRightGameInputProcessor.jnew_1 _collidableDestroyableDamageableLayer)
  (JR.clinitChain SpecialGameInputProcessor%)
  (define this (new SpecialAnalogRightGameInputProcessor% [jclass "SpecialAnalogRightGameInputProcessor"]))
  (SpecialAnalogRightGameInputProcessor.jinit_1 this _collidableDestroyableDamageableLayer)
  this)



