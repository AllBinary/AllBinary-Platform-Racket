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
;; package org.allbinary.game.layer.waypoint

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/layer/SelectionHudPaintable.rkt")
(lazy-require ["../../../../../org/allbinary/game/layer/NullPathFindingLayer.rkt" (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER)])
(lazy-require ["../../../../../org/allbinary/graphics/draw/KeyValueDrawString.rkt" (KeyValueDrawString.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/layer/SelectionHudPaintable.rkt"))

(define WaypointInfoHudPaintable%
  (class SelectionHudPaintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.waypoint.WaypointInfoHudPaintable")
    (field [f_keyvalueDrawString JR.null])
    (field [f_rtsLayerP JR.null])
    (field [f_textLine2Y 0])
    (define/override (jm_updateMeasurement_1 _graphics)
    (let ([_font JR.null])
      (let/ec jreturn
        (super jm_updateMeasurement_1 _graphics)
        (set! _font (JR.send _graphics jm_getFont_0))
        (JR.set-field! f_textLine2Y this (JR.i32 (+ (JR.get-field f_y this) (JR.send _font jm_getHeight_0)))))))
    (define/override (jm_updateSelectionInfo_0)
    (let ([_rtsLayer JR.null])
      (let/ec jreturn
        (set! _rtsLayer (JR.get-field f_rtsLayerP this))
        (JR.send this jm_setName_1 (JR.send _rtsLayer jm_getName_0))
        (JR.send this jm_setAnimationInterface_1 (JR.send _rtsLayer jm_getVerticleBuildAnimationInterface_0))
        (JR.send (JR.get-field f_keyvalueDrawString this) jm_update_1 (JR.send (JR.send _rtsLayer jm_getParentLayer_0) jm_getName_0)))))
    (define/public (jm_setRtsLayer_1 _rtsLayer)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_rtsLayerP this _rtsLayer))))
    (define/public (jm_getRtsLayer_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_rtsLayerP this)))))
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (super jm_paint_1 _graphics)
        (JR.send (JR.get-field f_keyvalueDrawString this) jm_paint_2 _graphics (JR.get-field f_textLine2Y this))
        (JR.send (JR.send this jm_getAnimationInterface_0) jm_paintXY_3 _graphics (JR.get-field f_imageX this) (JR.get-field f_y this)))))))
(define (WaypointInfoHudPaintable.jclassValue) WaypointInfoHudPaintable%)
(JR.registerType "WaypointInfoHudPaintable" WaypointInfoHudPaintable%)

(JR.registerClass! WaypointInfoHudPaintable% SelectionHudPaintable% #f)

(define (WaypointInfoHudPaintable.jinit_0 this)
  (SelectionHudPaintable.jinit_0 this)
    
    (set-field! f_rtsLayerP this (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_keyvalueDrawString this (KeyValueDrawString.jnew_2 "Owner: " (JR.get-field f_textX this))))))
(define (WaypointInfoHudPaintable.jnew_0)
  (JR.clinitChain SelectionHudPaintable%)
  (define this (new WaypointInfoHudPaintable% [jclass "WaypointInfoHudPaintable"]))
  (WaypointInfoHudPaintable.jinit_0 this)
  this)



