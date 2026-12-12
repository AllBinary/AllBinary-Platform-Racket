#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.collision

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define CollisionProcessor%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.collision.CollisionProcessor")
    (define/public (jm_isCollision_2 _myLayer _myLayer2)
    (let ()
      (let/ec jreturn
        (jreturn #f))))))
(define (CollisionProcessor.jclassValue) CollisionProcessor%)
(JR.registerType "CollisionProcessor" CollisionProcessor%)

(define (CollisionProcessor.jinit_0 this)
  (void))
(define (CollisionProcessor.jnew_0)
  (define this (new CollisionProcessor% [jclass "CollisionProcessor"]))
  (CollisionProcessor.jinit_0 this)
  this)



