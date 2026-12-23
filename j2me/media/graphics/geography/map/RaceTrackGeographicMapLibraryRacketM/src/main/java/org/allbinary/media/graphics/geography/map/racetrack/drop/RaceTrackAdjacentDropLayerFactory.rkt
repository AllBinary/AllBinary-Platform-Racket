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
;; package org.allbinary.media.graphics.geography.map.racetrack.drop

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/util/BasicArrayListUtil.rkt" (BasicArrayListUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define RaceTrackAdjacentDropLayerFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackAdjacentDropLayerFactory")
    (field [f_list JR.null])
    (field [f_basicArrayListUtil JR.null])
    (define/public (jm_clear_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_list this) jm_clear_0))))
    (define/public (jm_getSize_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_list this) jm_size_0)))))
    (define/public (jm_getRandomInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_basicArrayListUtil this) jm_getRandom_1 (JR.get-field f_list this))))))
    (define/public (jm_add_1 _layerInterfaceFactoryInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_list this) jm_add_1 _layerInterfaceFactoryInterface))))))
(define (RaceTrackAdjacentDropLayerFactory.jclassValue) RaceTrackAdjacentDropLayerFactory%)
(JR.registerType "RaceTrackAdjacentDropLayerFactory" RaceTrackAdjacentDropLayerFactory%)

(define RaceTrackAdjacentDropLayerFactory.jcell_DROP_LAYER_FACTORY 'jnone)
(define (RaceTrackAdjacentDropLayerFactory.jstatic_DROP_LAYER_FACTORY)
  (when (eq? RaceTrackAdjacentDropLayerFactory.jcell_DROP_LAYER_FACTORY 'jnone) (set! RaceTrackAdjacentDropLayerFactory.jcell_DROP_LAYER_FACTORY (RaceTrackAdjacentDropLayerFactory.jnew_0)))
  RaceTrackAdjacentDropLayerFactory.jcell_DROP_LAYER_FACTORY)
(define (RaceTrackAdjacentDropLayerFactory.jsetstatic_DROP_LAYER_FACTORY value) (set! RaceTrackAdjacentDropLayerFactory.jcell_DROP_LAYER_FACTORY value))

(define (RaceTrackAdjacentDropLayerFactory.jinit_0 this)
    (set-field! f_list this (BasicArrayListD.jnew_0))
    (set-field! f_basicArrayListUtil this (BasicArrayListUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (RaceTrackAdjacentDropLayerFactory.jnew_0)
  (define this (new RaceTrackAdjacentDropLayerFactory% [jclass "RaceTrackAdjacentDropLayerFactory"]))
  (RaceTrackAdjacentDropLayerFactory.jinit_0 this)
  this)

(define (RaceTrackAdjacentDropLayerFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (RaceTrackAdjacentDropLayerFactory.jstatic_DROP_LAYER_FACTORY)))))



