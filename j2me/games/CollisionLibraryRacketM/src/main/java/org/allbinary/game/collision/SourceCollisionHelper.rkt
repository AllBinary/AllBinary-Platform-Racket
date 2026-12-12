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
  "./CollisionHelper.rkt")
(provide (all-defined-out))
(provide (all-from-out "./CollisionHelper.rkt"))

(define SourceCollisionHelper%
  (class CollisionHelper%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.collision.SourceCollisionHelper")
    (define/override (jm_isCollidable_1 _layerInterface)
    (let ()
      (let/ec jreturn
        (when (not (eq? (JR.get-field f_sourceLayerInterface this) _layerInterface))
            (begin
            (jreturn #t)))
        (jreturn #f))))))
(define (SourceCollisionHelper.jclassValue) SourceCollisionHelper%)
(JR.registerType "SourceCollisionHelper" SourceCollisionHelper%)

(JR.registerClass! SourceCollisionHelper% CollisionHelper% #f)

(define (SourceCollisionHelper.jinit_1 this _layerInterface)
  (CollisionHelper.jinit_1 this _layerInterface)
    (let ()
      (let/ec jreturn
        (void))))
(define (SourceCollisionHelper.jnew_1 _layerInterface)
  (JR.clinitChain CollisionHelper%)
  (define this (new SourceCollisionHelper% [jclass "SourceCollisionHelper"]))
  (SourceCollisionHelper.jinit_1 this _layerInterface)
  this)



