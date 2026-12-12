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
;; package org.allbinary.animation.transition.shake

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./ShakeAnimationListener.rkt")
(provide (all-defined-out))
(provide (all-from-out "./ShakeAnimationListener.rkt"))

(define NoShakeAnimationListener%
  (class ShakeAnimationListener%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.transition.shake.NoShakeAnimationListener")))
(define (NoShakeAnimationListener.jclassValue) NoShakeAnimationListener%)
(JR.registerType "NoShakeAnimationListener" NoShakeAnimationListener%)

(JR.registerClass! NoShakeAnimationListener% ShakeAnimationListener% #f)

(define NoShakeAnimationListener.jcell_NO_SHAKE_ANIMATION_LISTENER 'jnone)
(define (NoShakeAnimationListener.jstatic_NO_SHAKE_ANIMATION_LISTENER)
  (JR.clinitChain ShakeAnimationListener%)
  (when (eq? NoShakeAnimationListener.jcell_NO_SHAKE_ANIMATION_LISTENER 'jnone) (set! NoShakeAnimationListener.jcell_NO_SHAKE_ANIMATION_LISTENER (NoShakeAnimationListener.jnew_0)))
  NoShakeAnimationListener.jcell_NO_SHAKE_ANIMATION_LISTENER)
(define (NoShakeAnimationListener.jsetstatic_NO_SHAKE_ANIMATION_LISTENER value)
  (JR.clinitChain ShakeAnimationListener%) (set! NoShakeAnimationListener.jcell_NO_SHAKE_ANIMATION_LISTENER value))

(define (NoShakeAnimationListener.jinit_0 this)
  (ShakeAnimationListener.jinit_0 this)
  (void))
(define (NoShakeAnimationListener.jnew_0)
  (JR.clinitChain ShakeAnimationListener%)
  (define this (new NoShakeAnimationListener% [jclass "NoShakeAnimationListener"]))
  (NoShakeAnimationListener.jinit_0 this)
  this)



