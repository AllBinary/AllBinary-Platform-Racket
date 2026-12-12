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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define LayerPlacementInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.LayerPlacementInterface")
    (define/public (jm_getWidth_0)
      (raise (JR.newException "AbstractMethodError" "getWidth")))
    (define/public (jm_getHeight_0)
      (raise (JR.newException "AbstractMethodError" "getHeight")))
    (define/public (jm_getLayerType_0)
      (raise (JR.newException "AbstractMethodError" "getLayerType")))
    (define/public (jm_getInstance_0)
      (raise (JR.newException "AbstractMethodError" "getInstance")))))
(define (LayerPlacementInterface.jclassValue) LayerPlacementInterface%)
(JR.registerType "LayerPlacementInterface" LayerPlacementInterface%)

(define (LayerPlacementInterface.jinit_0 this)
  (void))
(define (LayerPlacementInterface.jnew_0)
  (define this (new LayerPlacementInterface% [jclass "LayerPlacementInterface"]))
  (LayerPlacementInterface.jinit_0 this)
  this)



