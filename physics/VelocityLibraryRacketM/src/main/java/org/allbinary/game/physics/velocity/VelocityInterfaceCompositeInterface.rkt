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
;; package org.allbinary.game.physics.velocity

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define VelocityInterfaceCompositeInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface")
    (define/public (jm_getVelocityProperties_0)
      (raise (JR.newException "AbstractMethodError" "getVelocityProperties")))))
(define (VelocityInterfaceCompositeInterface.jclassValue) VelocityInterfaceCompositeInterface%)
(JR.registerType "VelocityInterfaceCompositeInterface" VelocityInterfaceCompositeInterface%)

(define (VelocityInterfaceCompositeInterface.jinit_0 this)
  (void))
(define (VelocityInterfaceCompositeInterface.jnew_0)
  (define this (new VelocityInterfaceCompositeInterface% [jclass "VelocityInterfaceCompositeInterface"]))
  (VelocityInterfaceCompositeInterface.jinit_0 this)
  this)



