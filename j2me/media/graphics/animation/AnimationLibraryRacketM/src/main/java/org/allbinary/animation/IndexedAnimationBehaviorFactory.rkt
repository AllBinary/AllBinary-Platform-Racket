#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
  "./AnimationBehaviorFactory.rkt")
(lazy-require ["./IndexedAnimationBehavior.rkt" (IndexedAnimationBehavior.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "./AnimationBehaviorFactory.rkt"))

(define IndexedAnimationBehaviorFactory%
  (class AnimationBehaviorFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.IndexedAnimationBehaviorFactory")
    (field [f_frameDelayTime 0])
    (field [f_loopTotal 0])
    (define/override (jm_getOrCreateInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (IndexedAnimationBehavior.jnew_2 (JR.get-field f_loopTotal this) (JR.get-field f_frameDelayTime this))))))))
(define (IndexedAnimationBehaviorFactory.jclassValue) IndexedAnimationBehaviorFactory%)
(JR.registerType "IndexedAnimationBehaviorFactory" IndexedAnimationBehaviorFactory%)

(JR.registerClass! IndexedAnimationBehaviorFactory% AnimationBehaviorFactory% #f)

(define (IndexedAnimationBehaviorFactory.jinit_2 this _loopTotal _frameDelayTime)
  (AnimationBehaviorFactory.jinit_0 this)
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_loopTotal this _loopTotal)
        (JR.set-field! f_frameDelayTime this _frameDelayTime))))
(define (IndexedAnimationBehaviorFactory.jnew_2 _loopTotal _frameDelayTime)
  (JR.clinitChain AnimationBehaviorFactory%)
  (define this (new IndexedAnimationBehaviorFactory% [jclass "IndexedAnimationBehaviorFactory"]))
  (IndexedAnimationBehaviorFactory.jinit_2 this _loopTotal _frameDelayTime)
  this)



