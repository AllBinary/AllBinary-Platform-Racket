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

(define SpecialStrafeLeftGameInputProcessor%
  (class SpecialGameInputProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.special.SpecialStrafeLeftGameInputProcessor")
    (define/override (jm_processEvent_2 _allbinaryLayerManager _gameKeyEvent)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_collidableDestroyableDamageableLayer this) jm_strafeLeft_0))))))
(define (SpecialStrafeLeftGameInputProcessor.jclassValue) SpecialStrafeLeftGameInputProcessor%)
(JR.registerType "SpecialStrafeLeftGameInputProcessor" SpecialStrafeLeftGameInputProcessor%)

(JR.registerClass! SpecialStrafeLeftGameInputProcessor% SpecialGameInputProcessor% #f)

(define (SpecialStrafeLeftGameInputProcessor.jinit_1 this _collidableDestroyableDamageableLayer)
  (SpecialGameInputProcessor.jinit_1 this _collidableDestroyableDamageableLayer)
    (let ()
      (let/ec jreturn
        (void))))
(define (SpecialStrafeLeftGameInputProcessor.jnew_1 _collidableDestroyableDamageableLayer)
  (JR.clinitChain SpecialGameInputProcessor%)
  (define this (new SpecialStrafeLeftGameInputProcessor% [jclass "SpecialStrafeLeftGameInputProcessor"]))
  (SpecialStrafeLeftGameInputProcessor.jinit_1 this _collidableDestroyableDamageableLayer)
  this)



