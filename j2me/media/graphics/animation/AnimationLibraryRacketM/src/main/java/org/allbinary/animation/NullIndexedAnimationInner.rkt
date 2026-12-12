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
;; package org.allbinary.animation

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "./NullIndexedAnimation.rkt")
(lazy-require ["./IndexedAnimationBehavior.rkt" (IndexedAnimationBehavior.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "./NullIndexedAnimation.rkt"))

(define NullIndexedAnimationInner%
  (class NullIndexedAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.NullIndexedAnimationInner")
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ()
      (let/ec jreturn (void))))))
(define (NullIndexedAnimationInner.jclassValue) NullIndexedAnimationInner%)
(JR.registerType "NullIndexedAnimationInner" NullIndexedAnimationInner%)

(JR.registerClass! NullIndexedAnimationInner% NullIndexedAnimation% #f)

(define (NullIndexedAnimationInner.jinit_0 this)
  (NullIndexedAnimation.jinit_1 this (IndexedAnimationBehavior.jnew_2 1 250))
    (let ()
      (let/ec jreturn
        (void))))
(define (NullIndexedAnimationInner.jnew_0)
  (JR.clinitChain NullIndexedAnimation%)
  (define this (new NullIndexedAnimationInner% [jclass "NullIndexedAnimationInner"]))
  (NullIndexedAnimationInner.jinit_0 this)
  this)



