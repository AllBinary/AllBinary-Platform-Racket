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
  "../../../../../org/allbinary/layer/AllBinaryLayerFactoryInterface.rkt")
(lazy-require ["./RaceTrackPickupLayer.rkt" (RaceTrackPickupLayer.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/layer/AllBinaryLayerFactoryInterface.rkt"))

(define RaceTrackPickupLayerFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.pickup.RaceTrackPickupLayerFactory")
    (define/public (jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (RaceTrackPickupLayer.jnew_0)))))))
(define (RaceTrackPickupLayerFactory.jclassValue) RaceTrackPickupLayerFactory%)
(JR.registerType "RaceTrackPickupLayerFactory" RaceTrackPickupLayerFactory%)

(define (RaceTrackPickupLayerFactory.jinit_0 this)
  (void))
(define (RaceTrackPickupLayerFactory.jnew_0)
  (define this (new RaceTrackPickupLayerFactory% [jclass "RaceTrackPickupLayerFactory"]))
  (RaceTrackPickupLayerFactory.jinit_0 this)
  this)



