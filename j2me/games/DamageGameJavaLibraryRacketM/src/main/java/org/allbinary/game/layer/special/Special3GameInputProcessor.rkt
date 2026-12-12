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

(define Special3GameInputProcessor%
  (class SpecialGameInputProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.special.Special3GameInputProcessor")
    (define/override (jm_processEvent_2 _allbinaryLayerManager _gameKeyEvent)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_collidableDestroyableDamageableLayer this) jm_special3_2 _allbinaryLayerManager _gameKeyEvent))))))
(define (Special3GameInputProcessor.jclassValue) Special3GameInputProcessor%)
(JR.registerType "Special3GameInputProcessor" Special3GameInputProcessor%)

(JR.registerClass! Special3GameInputProcessor% SpecialGameInputProcessor% #f)

(define (Special3GameInputProcessor.jinit_1 this _collidableDestroyableDamageableLayer)
  (SpecialGameInputProcessor.jinit_1 this _collidableDestroyableDamageableLayer)
    (let ()
      (let/ec jreturn
        (void))))
(define (Special3GameInputProcessor.jnew_1 _collidableDestroyableDamageableLayer)
  (JR.clinitChain SpecialGameInputProcessor%)
  (define this (new Special3GameInputProcessor% [jclass "Special3GameInputProcessor"]))
  (Special3GameInputProcessor.jinit_1 this _collidableDestroyableDamageableLayer)
  this)



