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
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define VectorAnimationFactoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.VectorAnimationFactoryInterface")
    (define/public (jm_getInstance_2 _points _basicColor)
      (raise (JR.newException "AbstractMethodError" "getInstance")))))
(define (VectorAnimationFactoryInterface.jclassValue) VectorAnimationFactoryInterface%)
(JR.registerType "VectorAnimationFactoryInterface" VectorAnimationFactoryInterface%)

(define (VectorAnimationFactoryInterface.jinit_0 this)
  (void))
(define (VectorAnimationFactoryInterface.jnew_0)
  (define this (new VectorAnimationFactoryInterface% [jclass "VectorAnimationFactoryInterface"]))
  (VectorAnimationFactoryInterface.jinit_0 this)
  this)



