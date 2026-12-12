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
  "./BasicAnimationInterfaceFactoryInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./BasicAnimationInterfaceFactoryInterface.rkt"))

(define ProceduralAnimationInterfaceFactoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface")
    (define/public (jm_getInstanceAnimation_1 _animationInterface)
      (raise (JR.newException "AbstractMethodError" "getInstanceAnimation")))))
(define (ProceduralAnimationInterfaceFactoryInterface.jclassValue) ProceduralAnimationInterfaceFactoryInterface%)
(JR.registerType "ProceduralAnimationInterfaceFactoryInterface" ProceduralAnimationInterfaceFactoryInterface%)

(define (ProceduralAnimationInterfaceFactoryInterface.jinit_0 this)
  (void))
(define (ProceduralAnimationInterfaceFactoryInterface.jnew_0)
  (define this (new ProceduralAnimationInterfaceFactoryInterface% [jclass "ProceduralAnimationInterfaceFactoryInterface"]))
  (ProceduralAnimationInterfaceFactoryInterface.jinit_0 this)
  this)



