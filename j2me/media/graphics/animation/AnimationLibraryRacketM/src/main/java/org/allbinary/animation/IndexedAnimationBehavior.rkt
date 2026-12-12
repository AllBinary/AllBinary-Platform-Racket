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
  "./AnimationBehavior.rkt")
(provide (all-defined-out))
(provide (all-from-out "./AnimationBehavior.rkt"))

(define IndexedAnimationBehavior%
  (class AnimationBehavior%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.IndexedAnimationBehavior")
    (field [f_frameDelayTime 0])
    (field [f_loopTotal 0])
    (field [f_elapsedTime 0])
    (field [f_loopIndex 0])
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_loopIndex this 0))))))
(define (IndexedAnimationBehavior.jclassValue) IndexedAnimationBehavior%)
(JR.registerType "IndexedAnimationBehavior" IndexedAnimationBehavior%)

(JR.registerClass! IndexedAnimationBehavior% AnimationBehavior% #f)

(define (IndexedAnimationBehavior.jinit_2 this _loopTotal _frameDelayTime)
  (AnimationBehavior.jinit_0 this)
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_loopTotal this _loopTotal)
        (JR.set-field! f_frameDelayTime this _frameDelayTime))))
(define (IndexedAnimationBehavior.jnew_2 _loopTotal _frameDelayTime)
  (JR.clinitChain AnimationBehavior%)
  (define this (new IndexedAnimationBehavior% [jclass "IndexedAnimationBehavior"]))
  (IndexedAnimationBehavior.jinit_2 this _loopTotal _frameDelayTime)
  this)



