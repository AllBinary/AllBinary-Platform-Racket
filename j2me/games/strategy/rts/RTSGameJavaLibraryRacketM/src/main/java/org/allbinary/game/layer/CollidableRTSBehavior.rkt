#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2003 AllBinary 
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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableBehavior.rkt")
(lazy-require ["../../../../org/allbinary/game/collision/CollisionTypeFactory.rkt" (CollisionTypeFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableBehavior.rkt"))

(define CollidableRTSBehavior%
  (class CollidableDestroyableDamageableBehavior%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.CollidableRTSBehavior")
    (define/override (jm_isCollision_2 _ownerLayer _collidableInterfaceCompositeInterface)
    (let ([_collisionTypeFactory JR.null][_collisionType JR.null])
      (let/ec jreturn
        (set! _collisionTypeFactory (CollisionTypeFactory.jm_getInstance_0))
        (set! _collisionType (JR.send (JR.send _collidableInterfaceCompositeInterface jm_getCollidableInferface_0) jm_getCollisionTypeWith_1 _ownerLayer))
        (if (eq? _collisionType (JR.get-field f_PICKUP _collisionTypeFactory))
            (begin
            (void))
            (if (eq? _collisionType (JR.get-field f_COLLISION _collisionTypeFactory))
            (begin
            (jreturn (super jm_isCollision_2 _ownerLayer _collidableInterfaceCompositeInterface)))
            (begin
            (if (or (or (or (<= (JR.send _collidableInterfaceCompositeInterface jm_getX2_0) (JR.send _ownerLayer jm_getXP_0)) (<= (JR.send _collidableInterfaceCompositeInterface jm_getY2_0) (JR.send _ownerLayer jm_getYP_0))) (>= (JR.send _collidableInterfaceCompositeInterface jm_getYP_0) (JR.send _ownerLayer jm_getY2_0))) (>= (JR.send _collidableInterfaceCompositeInterface jm_getXP_0) (JR.send _ownerLayer jm_getX2_0)))
                (begin
                (jreturn #f))
                (begin
                (jreturn #t))))))
        (jreturn #f))))
    (define/override (jm_collide_2 _ownerLayer _collidableInterfaceCompositeInterface)
    (let ([_collisionTypeFactory JR.null][_collisionType JR.null])
      (let/ec jreturn
        (set! _collisionTypeFactory (CollisionTypeFactory.jm_getInstance_0))
        (set! _collisionType (JR.send (JR.send _collidableInterfaceCompositeInterface jm_getCollidableInferface_0) jm_getCollisionTypeWith_1 _ownerLayer))
        (if (eq? _collisionType (JR.get-field f_PICKUP _collisionTypeFactory))
            (begin
            (void))
            (if (eq? _collisionType (JR.get-field f_COLLISION _collisionTypeFactory))
            (begin
            (super jm_collide_2 _ownerLayer _collidableInterfaceCompositeInterface))
            (begin
            (JR.send this jm_collideNone_2 _ownerLayer _collidableInterfaceCompositeInterface)))))))
    (define/public (jm_collideNone_2 _ownerLayer _collidableInterface)
    (let ()
      (let/ec jreturn (void))))))
(define (CollidableRTSBehavior.jclassValue) CollidableRTSBehavior%)
(JR.registerType "CollidableRTSBehavior" CollidableRTSBehavior%)

(JR.registerClass! CollidableRTSBehavior% CollidableDestroyableDamageableBehavior% #f)

(define (CollidableRTSBehavior.jinit_1 this _collidable)
  (CollidableDestroyableDamageableBehavior.jinit_1 this _collidable)
    (let ()
      (let/ec jreturn
        (void))))
(define (CollidableRTSBehavior.jnew_1 _collidable)
  (JR.clinitChain CollidableDestroyableDamageableBehavior%)
  (define this (new CollidableRTSBehavior% [jclass "CollidableRTSBehavior"]))
  (CollidableRTSBehavior.jinit_1 this _collidable)
  this)



