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
;; package org.allbinary.game.collision

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./CollidableNeverCollideBehavior.rkt")
(lazy-require ["./CollisionTypeFactory.rkt" (CollisionTypeFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./CollidableNeverCollideBehavior.rkt"))

(define CollidableAlwaysPickupNeverCollideBehavior%
  (class CollidableNeverCollideBehavior%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.collision.CollidableAlwaysPickupNeverCollideBehavior")
    (define/override (jm_getCollisionTypeWith_1 _layerInterface)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_PICKUP (CollisionTypeFactory.jm_getInstance_0))))))))
(define (CollidableAlwaysPickupNeverCollideBehavior.jclassValue) CollidableAlwaysPickupNeverCollideBehavior%)
(JR.registerType "CollidableAlwaysPickupNeverCollideBehavior" CollidableAlwaysPickupNeverCollideBehavior%)

(JR.registerClass! CollidableAlwaysPickupNeverCollideBehavior% CollidableNeverCollideBehavior% #f)

(define (CollidableAlwaysPickupNeverCollideBehavior.jinit_0 this)
  (CollidableNeverCollideBehavior.jinit_1 this #t)
    (let ()
      (let/ec jreturn
        (void))))
(define (CollidableAlwaysPickupNeverCollideBehavior.jnew_0)
  (JR.clinitChain CollidableNeverCollideBehavior%)
  (define this (new CollidableAlwaysPickupNeverCollideBehavior% [jclass "CollidableAlwaysPickupNeverCollideBehavior"]))
  (CollidableAlwaysPickupNeverCollideBehavior.jinit_0 this)
  this)



