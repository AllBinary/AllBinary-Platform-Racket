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
  "../../../../../org/allbinary/layer/LayerInterfaceFactoryInterface.rkt"
  "./PickedUpLayerInterfaceFactoryInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./PickedUpLayerInterfaceFactoryInterface.rkt"))
(provide (all-from-out "../../../../../org/allbinary/layer/LayerInterfaceFactoryInterface.rkt"))

(define CountedPickedUpLayerInterfaceFactoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryInterface")
    (define/public (jm_getId_0)
      (raise (JR.newException "AbstractMethodError" "getId")))
    (define/public (jm_getTotal_0)
      (raise (JR.newException "AbstractMethodError" "getTotal")))))
(define (CountedPickedUpLayerInterfaceFactoryInterface.jclassValue) CountedPickedUpLayerInterfaceFactoryInterface%)
(JR.registerType "CountedPickedUpLayerInterfaceFactoryInterface" CountedPickedUpLayerInterfaceFactoryInterface%)

(define (CountedPickedUpLayerInterfaceFactoryInterface.jinit_0 this)
  (void))
(define (CountedPickedUpLayerInterfaceFactoryInterface.jnew_0)
  (define this (new CountedPickedUpLayerInterfaceFactoryInterface% [jclass "CountedPickedUpLayerInterfaceFactoryInterface"]))
  (CountedPickedUpLayerInterfaceFactoryInterface.jinit_0 this)
  this)



