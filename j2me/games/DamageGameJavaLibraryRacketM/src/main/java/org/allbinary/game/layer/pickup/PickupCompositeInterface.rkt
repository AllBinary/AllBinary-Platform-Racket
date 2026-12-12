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
;; package org.allbinary.game.layer.pickup

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define PickupCompositeInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.pickup.PickupCompositeInterface")
    (define/public (jm_getPickupBehavior_0)
      (raise (JR.newException "AbstractMethodError" "getPickupBehavior")))
    (define/public (jm_setPickupBehavior_1 _pickupBehavior)
      (raise (JR.newException "AbstractMethodError" "setPickupBehavior")))))
(define (PickupCompositeInterface.jclassValue) PickupCompositeInterface%)
(JR.registerType "PickupCompositeInterface" PickupCompositeInterface%)

(define (PickupCompositeInterface.jinit_0 this)
  (void))
(define (PickupCompositeInterface.jnew_0)
  (define this (new PickupCompositeInterface% [jclass "PickupCompositeInterface"]))
  (PickupCompositeInterface.jinit_0 this)
  this)



