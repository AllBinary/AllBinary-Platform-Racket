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
  "./CollidableBaseBehaviorFactory.rkt")
(lazy-require ["./CollidableNeverCollideBehavior.rkt" (CollidableNeverCollideBehavior.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "./CollidableBaseBehaviorFactory.rkt"))

(define CollidableNeverCollideBehaviorFactory%
  (class CollidableBaseBehaviorFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.collision.CollidableNeverCollideBehaviorFactory")
    (field [f_instance JR.null])
    (define/override (jm_createBehavior_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_instance this)))))))
(define (CollidableNeverCollideBehaviorFactory.jclassValue) CollidableNeverCollideBehaviorFactory%)
(JR.registerType "CollidableNeverCollideBehaviorFactory" CollidableNeverCollideBehaviorFactory%)

(JR.registerClass! CollidableNeverCollideBehaviorFactory% CollidableBaseBehaviorFactory% #f)

(define CollidableNeverCollideBehaviorFactory.jcell_instanceC 'jnone)
(define (CollidableNeverCollideBehaviorFactory.jstatic_instanceC)
  (JR.clinitChain CollidableBaseBehaviorFactory%)
  (when (eq? CollidableNeverCollideBehaviorFactory.jcell_instanceC 'jnone) (set! CollidableNeverCollideBehaviorFactory.jcell_instanceC (CollidableNeverCollideBehaviorFactory.jnew_0)))
  CollidableNeverCollideBehaviorFactory.jcell_instanceC)
(define (CollidableNeverCollideBehaviorFactory.jsetstatic_instanceC value)
  (JR.clinitChain CollidableBaseBehaviorFactory%) (set! CollidableNeverCollideBehaviorFactory.jcell_instanceC value))

(define (CollidableNeverCollideBehaviorFactory.jinit_0 this)
  (CollidableBaseBehaviorFactory.jinit_0 this)
    (set-field! f_instance this (CollidableNeverCollideBehavior.jnew_1 #f))
  (void))
(define (CollidableNeverCollideBehaviorFactory.jnew_0)
  (JR.clinitChain CollidableBaseBehaviorFactory%)
  (define this (new CollidableNeverCollideBehaviorFactory% [jclass "CollidableNeverCollideBehaviorFactory"]))
  (CollidableNeverCollideBehaviorFactory.jinit_0 this)
  this)

(define (CollidableNeverCollideBehaviorFactory.jm_getInstance_0)
  (JR.clinitChain CollidableBaseBehaviorFactory%)
    (let ()
      (let/ec jreturn
        (jreturn (CollidableNeverCollideBehaviorFactory.jstatic_instanceC)))))



