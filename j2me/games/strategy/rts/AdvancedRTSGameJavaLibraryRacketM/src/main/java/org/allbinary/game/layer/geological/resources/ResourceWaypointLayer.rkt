#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2006 AllBinary 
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
;; package org.allbinary.game.layer.geological.resources

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/game/layer/waypoint/WaypointLayer.rkt")
(lazy-require ["./GeologicalResourceInfoHudPaintableSingleton.rkt" (GeologicalResourceInfoHudPaintableSingleton.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/game/layer/waypoint/WaypointLayer.rkt"))

(define ResourceWaypointLayer%
  (class WaypointLayer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.geological.resources.ResourceWaypointLayer")
    (define/override (jm_createHudPaintable_0)
    (let ([_rtsLayerHudPaintable JR.null])
      (let/ec jreturn
        (set! _rtsLayerHudPaintable (GeologicalResourceInfoHudPaintableSingleton.jm_getInstance_0))
        (JR.send _rtsLayerHudPaintable jm_setBasicColorP_1 (JR.send (JR.get-field f_allBinaryGameLayerManagerP this) jm_getForegroundBasicColor_0))
        (JR.send _rtsLayerHudPaintable jm_setRtsLayer_1 this)
        (jreturn _rtsLayerHudPaintable))))
    (define/override (jm_getHudPaintable_0)
    (let ([_rtsLayerHudPaintable JR.null])
      (let/ec jreturn
        (set! _rtsLayerHudPaintable (GeologicalResourceInfoHudPaintableSingleton.jm_getInstance_0))
        (jreturn _rtsLayerHudPaintable))))))
(define (ResourceWaypointLayer.jclassValue) ResourceWaypointLayer%)
(JR.registerType "ResourceWaypointLayer" ResourceWaypointLayer%)

(JR.registerClass! ResourceWaypointLayer% WaypointLayer% #f)

(define (ResourceWaypointLayer.jinit_10 this _remoteInfo _parentLayer _groupInterface _rootName _name _animationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y)
  (WaypointLayer.jinit_10 this _remoteInfo _parentLayer _groupInterface _rootName _name _animationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y)
    (let ()
      (let/ec jreturn
        (void))))
(define (ResourceWaypointLayer.jnew_10 _remoteInfo _parentLayer _groupInterface _rootName _name _animationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y)
  (JR.clinitChain WaypointLayer%)
  (define this (new ResourceWaypointLayer% [jclass "ResourceWaypointLayer"]))
  (ResourceWaypointLayer.jinit_10 this _remoteInfo _parentLayer _groupInterface _rootName _name _animationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y)
  this)



