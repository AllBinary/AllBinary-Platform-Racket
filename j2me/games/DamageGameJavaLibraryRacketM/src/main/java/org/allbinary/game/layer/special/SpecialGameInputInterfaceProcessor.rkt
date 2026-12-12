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
  "../../../../../org/allbinary/game/input/GameInputProcessor.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/input/GameInputProcessor.rkt"))

(define SpecialGameInputInterfaceProcessor%
  (class GameInputProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.special.SpecialGameInputInterfaceProcessor")
    (field [f_specialGameInputInterface JR.null])))
(define (SpecialGameInputInterfaceProcessor.jclassValue) SpecialGameInputInterfaceProcessor%)
(JR.registerType "SpecialGameInputInterfaceProcessor" SpecialGameInputInterfaceProcessor%)

(JR.registerClass! SpecialGameInputInterfaceProcessor% GameInputProcessor% #f)

(define (SpecialGameInputInterfaceProcessor.jinit_1 this _collidableDestroyableDamageableLayer)
  (GameInputProcessor.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_specialGameInputInterface this _collidableDestroyableDamageableLayer))))
(define (SpecialGameInputInterfaceProcessor.jnew_1 _collidableDestroyableDamageableLayer)
  (JR.clinitChain GameInputProcessor%)
  (define this (new SpecialGameInputInterfaceProcessor% [jclass "SpecialGameInputInterfaceProcessor"]))
  (SpecialGameInputInterfaceProcessor.jinit_1 this _collidableDestroyableDamageableLayer)
  this)



