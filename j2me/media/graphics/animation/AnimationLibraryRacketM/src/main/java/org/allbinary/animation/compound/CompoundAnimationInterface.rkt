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
;; package org.allbinary.animation.compound

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/AnimationInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/AnimationInterface.rkt"))

(define CompoundAnimationInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.compound.CompoundAnimationInterface")
    (define/public (jm_nextAnimation_0)
      (raise (JR.newException "AbstractMethodError" "nextAnimation")))
    (define/public (jm_previousAnimation_0)
      (raise (JR.newException "AbstractMethodError" "previousAnimation")))
    (define/public (jm_setAnimation_1 _index)
      (raise (JR.newException "AbstractMethodError" "setAnimation")))
    (define/public (jm_getCurrentAnimation_0)
      (raise (JR.newException "AbstractMethodError" "getCurrentAnimation")))))
(define (CompoundAnimationInterface.jclassValue) CompoundAnimationInterface%)
(JR.registerType "CompoundAnimationInterface" CompoundAnimationInterface%)

(define (CompoundAnimationInterface.jinit_0 this)
  (void))
(define (CompoundAnimationInterface.jnew_0)
  (define this (new CompoundAnimationInterface% [jclass "CompoundAnimationInterface"]))
  (CompoundAnimationInterface.jinit_0 this)
  this)



