#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2006 AllBinary 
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
;; package org.allbinary.game.layer.waypoint

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/layer/CollidableRTSBehavior.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/layer/CollidableRTSBehavior.rkt"))

(define CollidableWaypointBehavior%
  (class CollidableRTSBehavior%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.waypoint.CollidableWaypointBehavior")
    (define/override (jm_isCollision_2 _ownerLayer _collisionLayer)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/override (jm_collide_2 _ownerLayer _collisionLayer)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_isCollisionInterface_2 _ownerLayer _collidableInterface)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/override (jm_collideInterface_2 _ownerLayer _collidableInterface)
    (let ()
      (let/ec jreturn (void))))))
(define (CollidableWaypointBehavior.jclassValue) CollidableWaypointBehavior%)
(JR.registerType "CollidableWaypointBehavior" CollidableWaypointBehavior%)

(JR.registerClass! CollidableWaypointBehavior% CollidableRTSBehavior% #f)

(define (CollidableWaypointBehavior.jinit_1 this _collidable)
  (CollidableRTSBehavior.jinit_1 this _collidable)
    (let ()
      (let/ec jreturn
        (void))))
(define (CollidableWaypointBehavior.jnew_1 _collidable)
  (JR.clinitChain CollidableRTSBehavior%)
  (define this (new CollidableWaypointBehavior% [jclass "CollidableWaypointBehavior"]))
  (CollidableWaypointBehavior.jinit_1 this _collidable)
  this)



