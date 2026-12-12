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
;; package org.allbinary.animation.special

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/IndexedAnimationInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/IndexedAnimationInterface.rkt"))

(define SpecialAnimationInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.special.SpecialAnimationInterface")
    (define/public (jm_setLastFrame_0)
      (raise (JR.newException "AbstractMethodError" "setLastFrame")))
    (define/public (jm_isComplete_0)
      (raise (JR.newException "AbstractMethodError" "isComplete")))))
(define (SpecialAnimationInterface.jclassValue) SpecialAnimationInterface%)
(JR.registerType "SpecialAnimationInterface" SpecialAnimationInterface%)

(define (SpecialAnimationInterface.jinit_0 this)
  (void))
(define (SpecialAnimationInterface.jnew_0)
  (define this (new SpecialAnimationInterface% [jclass "SpecialAnimationInterface"]))
  (SpecialAnimationInterface.jinit_0 this)
  this)



