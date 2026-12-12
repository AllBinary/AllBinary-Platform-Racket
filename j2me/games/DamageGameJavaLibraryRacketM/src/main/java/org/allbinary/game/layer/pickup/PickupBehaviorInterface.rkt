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

(define PickupBehaviorInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.pickup.PickupBehaviorInterface")
    (define/public (jm_doPickup_1 _pickupProcessorInterface)
      (raise (JR.newException "AbstractMethodError" "doPickup")))
    (define/public (jm_doPickupLayer_1 _pickupLayerInterface)
      (raise (JR.newException "AbstractMethodError" "doPickupLayer")))))
(define (PickupBehaviorInterface.jclassValue) PickupBehaviorInterface%)
(JR.registerType "PickupBehaviorInterface" PickupBehaviorInterface%)

(define (PickupBehaviorInterface.jinit_0 this)
  (void))
(define (PickupBehaviorInterface.jnew_0)
  (define this (new PickupBehaviorInterface% [jclass "PickupBehaviorInterface"]))
  (PickupBehaviorInterface.jinit_0 this)
  this)



