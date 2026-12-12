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

(define AnimationInterfaceCompositeInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.AnimationInterfaceCompositeInterface")
    (define/public (jm_getAnimationInterface_0)
      (raise (JR.newException "AbstractMethodError" "getAnimationInterface")))))
(define (AnimationInterfaceCompositeInterface.jclassValue) AnimationInterfaceCompositeInterface%)
(JR.registerType "AnimationInterfaceCompositeInterface" AnimationInterfaceCompositeInterface%)

(define (AnimationInterfaceCompositeInterface.jinit_0 this)
  (void))
(define (AnimationInterfaceCompositeInterface.jnew_0)
  (define this (new AnimationInterfaceCompositeInterface% [jclass "AnimationInterfaceCompositeInterface"]))
  (AnimationInterfaceCompositeInterface.jinit_0 this)
  this)



