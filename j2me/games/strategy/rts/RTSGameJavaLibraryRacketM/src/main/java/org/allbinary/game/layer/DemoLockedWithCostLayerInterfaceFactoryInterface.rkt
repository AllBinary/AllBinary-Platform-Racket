#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2003 AllBinary 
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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./CostLayerInterfaceFactoryInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./CostLayerInterfaceFactoryInterface.rkt"))

(define DemoLockedWithCostLayerInterfaceFactoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.DemoLockedWithCostLayerInterfaceFactoryInterface")
    (define/public (jm_isDemoLocked_0)
      (raise (JR.newException "AbstractMethodError" "isDemoLocked")))))
(define (DemoLockedWithCostLayerInterfaceFactoryInterface.jclassValue) DemoLockedWithCostLayerInterfaceFactoryInterface%)
(JR.registerType "DemoLockedWithCostLayerInterfaceFactoryInterface" DemoLockedWithCostLayerInterfaceFactoryInterface%)

(define (DemoLockedWithCostLayerInterfaceFactoryInterface.jinit_0 this)
  (void))
(define (DemoLockedWithCostLayerInterfaceFactoryInterface.jnew_0)
  (define this (new DemoLockedWithCostLayerInterfaceFactoryInterface% [jclass "DemoLockedWithCostLayerInterfaceFactoryInterface"]))
  (DemoLockedWithCostLayerInterfaceFactoryInterface.jinit_0 this)
  this)



