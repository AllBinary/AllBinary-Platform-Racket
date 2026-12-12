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
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/layer/LayerInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/layer/LayerInterface.rkt"))

(define PickedUpLayerInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.pickup.PickedUpLayerInterface")
    (define/public (jm_getPickedUpLayerInterfaceFactoryInterface_0)
      (raise (JR.newException "AbstractMethodError" "getPickedUpLayerInterfaceFactoryInterface")))
    (define/public (jm_setPickedUp_0)
      (raise (JR.newException "AbstractMethodError" "setPickedUp")))))
(define (PickedUpLayerInterface.jclassValue) PickedUpLayerInterface%)
(JR.registerType "PickedUpLayerInterface" PickedUpLayerInterface%)

(define (PickedUpLayerInterface.jinit_0 this)
  (void))
(define (PickedUpLayerInterface.jnew_0)
  (define this (new PickedUpLayerInterface% [jclass "PickedUpLayerInterface"]))
  (PickedUpLayerInterface.jinit_0 this)
  this)



