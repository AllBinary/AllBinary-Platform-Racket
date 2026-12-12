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

(define PickupProcessorInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.pickup.PickupProcessorInterface")
    (define/public (jm_process_1 _sourceLayerInterface)
      (raise (JR.newException "AbstractMethodError" "process")))))
(define (PickupProcessorInterface.jclassValue) PickupProcessorInterface%)
(JR.registerType "PickupProcessorInterface" PickupProcessorInterface%)

(define (PickupProcessorInterface.jinit_0 this)
  (void))
(define (PickupProcessorInterface.jnew_0)
  (define this (new PickupProcessorInterface% [jclass "PickupProcessorInterface"]))
  (PickupProcessorInterface.jinit_0 this)
  this)



