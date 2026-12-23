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
  "../../../../org/allbinary/layer/LayerInterfaceFactoryInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/layer/LayerInterfaceFactoryInterface.rkt"))

(define CostLayerInterfaceFactoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.CostLayerInterfaceFactoryInterface")
    (define/public (jm_getCost_0)
      (raise (JR.newException "AbstractMethodError" "getCost")))))
(define (CostLayerInterfaceFactoryInterface.jclassValue) CostLayerInterfaceFactoryInterface%)
(JR.registerType "CostLayerInterfaceFactoryInterface" CostLayerInterfaceFactoryInterface%)

(define (CostLayerInterfaceFactoryInterface.jinit_0 this)
  (void))
(define (CostLayerInterfaceFactoryInterface.jnew_0)
  (define this (new CostLayerInterfaceFactoryInterface% [jclass "CostLayerInterfaceFactoryInterface"]))
  (CostLayerInterfaceFactoryInterface.jinit_0 this)
  this)



