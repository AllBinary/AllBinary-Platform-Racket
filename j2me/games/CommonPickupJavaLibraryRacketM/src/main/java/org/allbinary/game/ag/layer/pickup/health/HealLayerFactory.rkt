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
;; package org.allbinary.game.ag.layer.pickup.health

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../org/allbinary/layer/AllBinaryLayerFactoryInterface.rkt")
(lazy-require ["./HealLayer.rkt" (HealLayer.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/layer/AllBinaryLayerFactoryInterface.rkt"))

(define HealLayerFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.layer.pickup.health.HealLayerFactory")
    (define/public (jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (HealLayer.jnew_0)))))))
(define (HealLayerFactory.jclassValue) HealLayerFactory%)
(JR.registerType "HealLayerFactory" HealLayerFactory%)

(define (HealLayerFactory.jinit_0 this)
  (void))
(define (HealLayerFactory.jnew_0)
  (define this (new HealLayerFactory% [jclass "HealLayerFactory"]))
  (HealLayerFactory.jinit_0 this)
  this)



