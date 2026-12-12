#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.animation

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "./IndexedAnimation.rkt")
(provide (all-defined-out))
(provide (all-from-out "./IndexedAnimation.rkt"))

(define NullIndexedAnimation%
  (class IndexedAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.NullIndexedAnimation")
    (define/override (jm_getAnimationSize_0)
    (let ()
      (let/ec jreturn
        (jreturn 0))))))
(define (NullIndexedAnimation.jclassValue) NullIndexedAnimation%)
(JR.registerType "NullIndexedAnimation" NullIndexedAnimation%)

(JR.registerClass! NullIndexedAnimation% IndexedAnimation% #f)

(define (NullIndexedAnimation.jinit_1 this _animationBehavior)
  (IndexedAnimation.jinit_1 this _animationBehavior)
    (let ()
      (let/ec jreturn
        (void))))
(define (NullIndexedAnimation.jnew_1 _animationBehavior)
  (JR.clinitChain IndexedAnimation%)
  (define this (new NullIndexedAnimation% [jclass "NullIndexedAnimation"]))
  (NullIndexedAnimation.jinit_1 this _animationBehavior)
  this)



