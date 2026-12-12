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
;; package org.allbinary.game.combat.destroy

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./DestroyableBaseBehavior.rkt")
(lazy-require ["./DestroyedLayerProcessor.rkt" (DestroyedLayerProcessor.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./DestroyableBaseBehavior.rkt"))

(define DestroyableSimpleBehavior%
  (class DestroyableBaseBehavior%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.combat.destroy.DestroyableSimpleBehavior")
    (field [f_ownerLayer JR.null])
    (field [f_destroyed #f])
    (define/override (jm_isDestroyed_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_destroyed this)))))
    (define/override (jm_setDestroyed_1 _destroyed)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_destroyed this _destroyed)
        (when (JR.send this jm_isDestroyed_0)
            (begin
            (JR.send (DestroyedLayerProcessor.jm_getInstance_0) jm_add_1 (JR.get-field f_ownerLayer this)))))))))
(define (DestroyableSimpleBehavior.jclassValue) DestroyableSimpleBehavior%)
(JR.registerType "DestroyableSimpleBehavior" DestroyableSimpleBehavior%)

(JR.registerClass! DestroyableSimpleBehavior% DestroyableBaseBehavior% #f)

(define (DestroyableSimpleBehavior.jinit_1 this _ownerLayer)
  (DestroyableBaseBehavior.jinit_0 this)
    
    (set-field! f_destroyed this #f)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_ownerLayer this _ownerLayer))))
(define (DestroyableSimpleBehavior.jnew_1 _ownerLayer)
  (JR.clinitChain DestroyableBaseBehavior%)
  (define this (new DestroyableSimpleBehavior% [jclass "DestroyableSimpleBehavior"]))
  (DestroyableSimpleBehavior.jinit_1 this _ownerLayer)
  this)



