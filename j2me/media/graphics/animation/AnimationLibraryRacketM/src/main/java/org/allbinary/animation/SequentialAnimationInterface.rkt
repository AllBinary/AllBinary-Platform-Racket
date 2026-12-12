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
  "./AnimationInterface.rkt"
  "./SequenceInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./AnimationInterface.rkt"))
(provide (all-from-out "./SequenceInterface.rkt"))

(define SequentialAnimationInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.SequentialAnimationInterface")
    (define/public (jm_getSize_0)
      (raise (JR.newException "AbstractMethodError" "getSize")))
    (define/public (jm_previousFrame_0)
      (raise (JR.newException "AbstractMethodError" "previousFrame")))))
(define (SequentialAnimationInterface.jclassValue) SequentialAnimationInterface%)
(JR.registerType "SequentialAnimationInterface" SequentialAnimationInterface%)

(define (SequentialAnimationInterface.jinit_0 this)
  (void))
(define (SequentialAnimationInterface.jnew_0)
  (define this (new SequentialAnimationInterface% [jclass "SequentialAnimationInterface"]))
  (SequentialAnimationInterface.jinit_0 this)
  this)



