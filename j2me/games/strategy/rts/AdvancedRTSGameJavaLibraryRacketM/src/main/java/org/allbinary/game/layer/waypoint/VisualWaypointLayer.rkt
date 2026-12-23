#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2002 AllBinary 
;;  
;; By agreeing to this license you and any business entity you represent are 
;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;  
;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;  
;; Created By: Travis Berthelot  
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer.waypoint

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./WaypointLayer.rkt")
(lazy-require ["./WaypointInfoHudPaintableSingleton.rkt" (WaypointInfoHudPaintableSingleton.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./WaypointLayer.rkt"))

(define VisualWaypointLayer%
  (class WaypointLayer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.waypoint.VisualWaypointLayer")
    (define/override (jm_createHudPaintable_0)
    (let ([_rtsLayerHudPaintable JR.null])
      (let/ec jreturn
        (set! _rtsLayerHudPaintable (WaypointInfoHudPaintableSingleton.jm_getInstance_0))
        (JR.send _rtsLayerHudPaintable jm_setBasicColorP_1 (JR.send (JR.get-field f_allBinaryGameLayerManagerP this) jm_getForegroundBasicColor_0))
        (JR.send _rtsLayerHudPaintable jm_setRtsLayer_1 this)
        (jreturn _rtsLayerHudPaintable))))
    (define/override (jm_getHudPaintable_0)
    (let ([_rtsLayerHudPaintable JR.null])
      (let/ec jreturn
        (set! _rtsLayerHudPaintable (WaypointInfoHudPaintableSingleton.jm_getInstance_0))
        (jreturn _rtsLayerHudPaintable))))))
(define (VisualWaypointLayer.jclassValue) VisualWaypointLayer%)
(JR.registerType "VisualWaypointLayer" VisualWaypointLayer%)

(JR.registerClass! VisualWaypointLayer% WaypointLayer% #f)

(define (VisualWaypointLayer.jinit_10 this _remoteInfo _parentLayer _groupInterface _rootName _name _animationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y)
  (WaypointLayer.jinit_10 this _remoteInfo _parentLayer _groupInterface _rootName _name _animationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y)
    (let ()
      (let/ec jreturn
        (void))))
(define (VisualWaypointLayer.jnew_10 _remoteInfo _parentLayer _groupInterface _rootName _name _animationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y)
  (JR.clinitChain WaypointLayer%)
  (define this (new VisualWaypointLayer% [jclass "VisualWaypointLayer"]))
  (VisualWaypointLayer.jinit_10 this _remoteInfo _parentLayer _groupInterface _rootName _name _animationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y)
  this)



