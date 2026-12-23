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
;; package org.allbinary.media.graphics.geography.map.racetrack.threed

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define AllBinaryThreedTiledLayerFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.threed.AllBinaryThreedTiledLayerFactory")
    (define/public (jm_getInstance_2 _raceTrackInfo _raceTrackData)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "Exception" "No Threed")))))))
(define (AllBinaryThreedTiledLayerFactory.jclassValue) AllBinaryThreedTiledLayerFactory%)
(JR.registerType "AllBinaryThreedTiledLayerFactory" AllBinaryThreedTiledLayerFactory%)

(define AllBinaryThreedTiledLayerFactory.jcell_instance 'jnone)
(define (AllBinaryThreedTiledLayerFactory.jstatic_instance)
  (when (eq? AllBinaryThreedTiledLayerFactory.jcell_instance 'jnone) (set! AllBinaryThreedTiledLayerFactory.jcell_instance (AllBinaryThreedTiledLayerFactory.jnew_0)))
  AllBinaryThreedTiledLayerFactory.jcell_instance)
(define (AllBinaryThreedTiledLayerFactory.jsetstatic_instance value) (set! AllBinaryThreedTiledLayerFactory.jcell_instance value))

(define (AllBinaryThreedTiledLayerFactory.jinit_0 this)
  (void))
(define (AllBinaryThreedTiledLayerFactory.jnew_0)
  (define this (new AllBinaryThreedTiledLayerFactory% [jclass "AllBinaryThreedTiledLayerFactory"]))
  (AllBinaryThreedTiledLayerFactory.jinit_0 this)
  this)

(define (AllBinaryThreedTiledLayerFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AllBinaryThreedTiledLayerFactory.jstatic_instance)))))



