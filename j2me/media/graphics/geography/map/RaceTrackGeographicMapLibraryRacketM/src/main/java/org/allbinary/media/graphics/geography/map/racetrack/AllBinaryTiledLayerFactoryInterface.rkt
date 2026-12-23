#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.media.graphics.geography.map.racetrack

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define AllBinaryTiledLayerFactoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface")
    (define/public (jm_getInstance_2 _raceTrackInfo _raceTrackData)
      (raise (JR.newException "AbstractMethodError" "getInstance")))
    (define/public (jm_getMiniInstance_1 _raceTrackData)
      (raise (JR.newException "AbstractMethodError" "getMiniInstance")))))
(define (AllBinaryTiledLayerFactoryInterface.jclassValue) AllBinaryTiledLayerFactoryInterface%)
(JR.registerType "AllBinaryTiledLayerFactoryInterface" AllBinaryTiledLayerFactoryInterface%)

(define (AllBinaryTiledLayerFactoryInterface.jinit_0 this)
  (void))
(define (AllBinaryTiledLayerFactoryInterface.jnew_0)
  (define this (new AllBinaryTiledLayerFactoryInterface% [jclass "AllBinaryTiledLayerFactoryInterface"]))
  (AllBinaryTiledLayerFactoryInterface.jinit_0 this)
  this)



