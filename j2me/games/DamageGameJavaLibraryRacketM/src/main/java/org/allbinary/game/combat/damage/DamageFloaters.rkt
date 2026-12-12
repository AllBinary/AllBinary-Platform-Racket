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
;; package org.allbinary.game.combat.damage

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/graphics/paint/Paintable.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/graphics/paint/Paintable.rkt"))

(define DamageFloaters%
  (class Paintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.combat.damage.DamageFloaters")
    (define/public (jm_add_1 _damage)
    (let ()
      (let/ec jreturn (void))))))
(define (DamageFloaters.jclassValue) DamageFloaters%)
(JR.registerType "DamageFloaters" DamageFloaters%)

(JR.registerClass! DamageFloaters% Paintable% #f)

(define DamageFloaters.jcell_SINGLETON 'jnone)
(define (DamageFloaters.jstatic_SINGLETON)
  (JR.clinitChain Paintable%)
  (when (eq? DamageFloaters.jcell_SINGLETON 'jnone) (set! DamageFloaters.jcell_SINGLETON (DamageFloaters.jnew_0)))
  DamageFloaters.jcell_SINGLETON)
(define (DamageFloaters.jsetstatic_SINGLETON value)
  (JR.clinitChain Paintable%) (set! DamageFloaters.jcell_SINGLETON value))

(define (DamageFloaters.jinit_0 this)
  (Paintable.jinit_0 this)
  (void))
(define (DamageFloaters.jnew_0)
  (JR.clinitChain Paintable%)
  (define this (new DamageFloaters% [jclass "DamageFloaters"]))
  (DamageFloaters.jinit_0 this)
  this)

(define (DamageFloaters.jm_getInstance_0)
  (JR.clinitChain Paintable%)
    (let ()
      (let/ec jreturn
        (jreturn (DamageFloaters.jstatic_SINGLETON)))))



