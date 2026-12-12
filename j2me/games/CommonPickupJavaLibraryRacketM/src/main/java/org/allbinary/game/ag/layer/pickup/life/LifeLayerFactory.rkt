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
;; package org.allbinary.game.ag.layer.pickup.life

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../org/allbinary/layer/AllBinaryLayerFactoryInterface.rkt")
(lazy-require ["./LifeLayer.rkt" (LifeLayer.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/layer/AllBinaryLayerFactoryInterface.rkt"))

(define LifeLayerFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.layer.pickup.life.LifeLayerFactory")
    (define/public (jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (LifeLayer.jnew_0)))))))
(define (LifeLayerFactory.jclassValue) LifeLayerFactory%)
(JR.registerType "LifeLayerFactory" LifeLayerFactory%)

(define (LifeLayerFactory.jinit_0 this)
  (void))
(define (LifeLayerFactory.jnew_0)
  (define this (new LifeLayerFactory% [jclass "LifeLayerFactory"]))
  (LifeLayerFactory.jinit_0 this)
  this)



