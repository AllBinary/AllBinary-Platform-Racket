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

(define SpecialRightGameInputInterfaceProcessor%
  (class SpecialGameInputInterfaceProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.special.SpecialRightGameInputInterfaceProcessor")
    (define/override (jm_processEvent_2 _allbinaryLayerManager _gameKeyEvent)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_specialGameInputInterface this) jm_right_0))))))
(define (SpecialRightGameInputInterfaceProcessor.jclassValue) SpecialRightGameInputInterfaceProcessor%)
(JR.registerType "SpecialRightGameInputInterfaceProcessor" SpecialRightGameInputInterfaceProcessor%)

(JR.registerClass! SpecialRightGameInputInterfaceProcessor% SpecialGameInputInterfaceProcessor% #f)

(define (SpecialRightGameInputInterfaceProcessor.jinit_1 this _collidableDestroyableDamageableLayer)
  (SpecialGameInputInterfaceProcessor.jinit_1 this _collidableDestroyableDamageableLayer)
    (let ()
      (let/ec jreturn
        (void))))
(define (SpecialRightGameInputInterfaceProcessor.jnew_1 _collidableDestroyableDamageableLayer)
  (JR.clinitChain SpecialGameInputInterfaceProcessor%)
  (define this (new SpecialRightGameInputInterfaceProcessor% [jclass "SpecialRightGameInputInterfaceProcessor"]))
  (SpecialRightGameInputInterfaceProcessor.jinit_1 this _collidableDestroyableDamageableLayer)
  this)



