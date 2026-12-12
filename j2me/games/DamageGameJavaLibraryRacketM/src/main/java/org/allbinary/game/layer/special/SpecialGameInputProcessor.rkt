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

(define SpecialGameInputProcessor%
  (class GameInputProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.special.SpecialGameInputProcessor")
    (field [f_collidableDestroyableDamageableLayer JR.null])))
(define (SpecialGameInputProcessor.jclassValue) SpecialGameInputProcessor%)
(JR.registerType "SpecialGameInputProcessor" SpecialGameInputProcessor%)

(JR.registerClass! SpecialGameInputProcessor% GameInputProcessor% #f)

(define (SpecialGameInputProcessor.jinit_1 this _collidableDestroyableDamageableLayer)
  (GameInputProcessor.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_collidableDestroyableDamageableLayer this _collidableDestroyableDamageableLayer))))
(define (SpecialGameInputProcessor.jnew_1 _collidableDestroyableDamageableLayer)
  (JR.clinitChain GameInputProcessor%)
  (define this (new SpecialGameInputProcessor% [jclass "SpecialGameInputProcessor"]))
  (SpecialGameInputProcessor.jinit_1 this _collidableDestroyableDamageableLayer)
  this)



