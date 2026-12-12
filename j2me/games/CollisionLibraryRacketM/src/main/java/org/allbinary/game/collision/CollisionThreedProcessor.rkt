#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.collision

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./CollisionProcessor.rkt")
(provide (all-defined-out))
(provide (all-from-out "./CollisionProcessor.rkt"))

(define CollisionThreedProcessor%
  (class CollisionProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.collision.CollisionThreedProcessor")
    (define/override (jm_isCollision_2 _myLayer _myLayer2)
    (let ()
      (let/ec jreturn
        (if (or (or (or (or (or (>= (JR.send _myLayer2 jm_getXP_0) (JR.send _myLayer jm_getX2_0)) (>= (JR.send _myLayer2 jm_getYP_0) (JR.send _myLayer jm_getY2_0))) (<= (JR.send _myLayer2 jm_getX2_0) (JR.send _myLayer jm_getXP_0))) (<= (JR.send _myLayer2 jm_getY2_0) (JR.send _myLayer jm_getYP_0))) (< (JR.send _myLayer2 jm_getZP_0) (JR.send _myLayer jm_getZ2_0))) (> (JR.send _myLayer2 jm_getZ2_0) (JR.send _myLayer jm_getZP_0)))
            (begin
            (jreturn #f))
            (begin
            (jreturn #t))))))))
(define (CollisionThreedProcessor.jclassValue) CollisionThreedProcessor%)
(JR.registerType "CollisionThreedProcessor" CollisionThreedProcessor%)

(JR.registerClass! CollisionThreedProcessor% CollisionProcessor% #f)

(define (CollisionThreedProcessor.jinit_0 this)
  (CollisionProcessor.jinit_0 this)
  (void))
(define (CollisionThreedProcessor.jnew_0)
  (JR.clinitChain CollisionProcessor%)
  (define this (new CollisionThreedProcessor% [jclass "CollisionThreedProcessor"]))
  (CollisionThreedProcessor.jinit_0 this)
  this)



