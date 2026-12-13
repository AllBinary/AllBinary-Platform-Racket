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
  "../../../org/allbinary/graphics/color/ColorCompositeInterface.rkt"
  "./IndexedAnimationInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./IndexedAnimationInterface.rkt"))
(provide (all-from-out "../../../org/allbinary/graphics/color/ColorCompositeInterface.rkt"))

(define VectorAnimationInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.VectorAnimationInterface")
    (define/public (jm_getPoints_1 _frame)
      (raise (JR.newException "AbstractMethodError" "getPoints")))))
(define (VectorAnimationInterface.jclassValue) VectorAnimationInterface%)
(JR.registerType "VectorAnimationInterface" VectorAnimationInterface%)

(define (VectorAnimationInterface.jinit_0 this)
  (void))
(define (VectorAnimationInterface.jnew_0)
  (define this (new VectorAnimationInterface% [jclass "VectorAnimationInterface"]))
  (VectorAnimationInterface.jinit_0 this)
  this)



