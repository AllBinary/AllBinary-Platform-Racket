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
  "./SpecialGameInputInterfaceProcessor.rkt")
(provide (all-defined-out))
(provide (all-from-out "./SpecialGameInputInterfaceProcessor.rkt"))

(define Special4GameInputInterfaceProcessor%
  (class SpecialGameInputInterfaceProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.special.Special4GameInputInterfaceProcessor")
    (define/override (jm_processEvent_2 _allbinaryLayerManager _gameKeyEvent)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_specialGameInputInterface this) jm_special4_2 _allbinaryLayerManager _gameKeyEvent))))))
(define (Special4GameInputInterfaceProcessor.jclassValue) Special4GameInputInterfaceProcessor%)
(JR.registerType "Special4GameInputInterfaceProcessor" Special4GameInputInterfaceProcessor%)

(JR.registerClass! Special4GameInputInterfaceProcessor% SpecialGameInputInterfaceProcessor% #f)

(define (Special4GameInputInterfaceProcessor.jinit_1 this _collidableDestroyableDamageableLayer)
  (SpecialGameInputInterfaceProcessor.jinit_1 this _collidableDestroyableDamageableLayer)
    (let ()
      (let/ec jreturn
        (void))))
(define (Special4GameInputInterfaceProcessor.jnew_1 _collidableDestroyableDamageableLayer)
  (JR.clinitChain SpecialGameInputInterfaceProcessor%)
  (define this (new Special4GameInputInterfaceProcessor% [jclass "Special4GameInputInterfaceProcessor"]))
  (Special4GameInputInterfaceProcessor.jinit_1 this _collidableDestroyableDamageableLayer)
  this)



