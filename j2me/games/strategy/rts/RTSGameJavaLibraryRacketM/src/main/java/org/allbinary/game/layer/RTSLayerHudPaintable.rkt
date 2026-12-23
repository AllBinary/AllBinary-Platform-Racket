#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2003 AllBinary 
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
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/graphics/font/UpdateMyFontInterface.rkt"
  "./SelectionHudPaintable.rkt")
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/AndroidUtil.rkt" (AndroidUtil.jm_isAndroid_0)])
(lazy-require ["../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.rkt" (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./SelectionHudPaintable.rkt"))
(provide (all-from-out "../../../../org/allbinary/graphics/font/UpdateMyFontInterface.rkt"))

(define RTSLayerHudPaintable%
  (class SelectionHudPaintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.RTSLayerHudPaintable")
    (field [f_weaponProperties JR.null])
    (field [f_rtsLayer JR.null])
    (field [f_costY 0])
    (field [f_costY1 0])
    (field [f_fontHeight 0])
    (define/override (jm_updateMeasurement_1 _graphics)
    (let ([_font JR.null])
      (let/ec jreturn
        (super jm_updateMeasurement_1 _graphics)
        (set! _font (JR.send _graphics jm_getFont_0))
        (JR.set-field! f_fontHeight this (JR.send _font jm_getHeight_0))
        (JR.set-field! f_costY1 this (JR.i32 (+ (JR.get-field f_y this) (JR.i32 (* (JR.i32 (+ (JR.length (JR.get-field f_weaponProperties this)) 1)) (JR.get-field f_fontHeight this))))))
        (if (not (AndroidUtil.jm_isAndroid_0))
            (begin
            (JR.set-field! f_costY this (JR.get-field f_costY1 this)))
            (begin
            (JR.set-field! f_costY this (JR.i32 (+ (JR.get-field f_y this) (JR.i32 (* (JR.i32 (+ (JR.length (JR.get-field f_weaponProperties this)) 2)) (JR.get-field f_fontHeight this)))))))))))
    (define/override (jm_updateSelectionInfo_0)
    (let ([_partInterface JR.null])
      (let/ec jreturn
        (JR.send this jm_setName_1 (JR.send (JR.send this jm_getRtsLayer_0) jm_getName_0))
        (set! _partInterface (vector-ref (JR.send (JR.send this jm_getRtsLayer_0) jm_getPartInterfaceArray_0) 0))
        (JR.set-field! f_weaponProperties this (JR.send (JR.send _partInterface jm_getWeaponProperties_0) jm_toStringArray_0))
        (JR.set-field! f_myFontProcessor this (JR.get-field f_updateMyFontProcessor this)))))
    (define/override (jm_paint_1 _graphics)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
        (super jm_paint_1 _graphics)
        (set! _size (JR.length (JR.get-field f_weaponProperties this)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send _graphics jm_drawString_4 (vector-ref (JR.get-field f_weaponProperties this) _index) (JR.get-field f_textX this) (JR.i32 (+ (JR.get-field f_y this) (JR.i32 (* (JR.i32 (+ _index 1)) (JR.get-field f_fontHeight this))))) 0))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_setRtsLayer_1 _rtsLayer)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_rtsLayer this _rtsLayer))))
    (define/public (jm_getRtsLayer_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_rtsLayer this)))))))
(define (RTSLayerHudPaintable.jclassValue) RTSLayerHudPaintable%)
(JR.registerType "RTSLayerHudPaintable" RTSLayerHudPaintable%)

(JR.registerClass! RTSLayerHudPaintable% SelectionHudPaintable% #f)

(define RTSLayerHudPaintable.jcell_instance 'jnone)
(define (RTSLayerHudPaintable.jstatic_instance)
  (JR.clinitChain SelectionHudPaintable%)
  (when (eq? RTSLayerHudPaintable.jcell_instance 'jnone) (set! RTSLayerHudPaintable.jcell_instance (RTSLayerHudPaintable.jnew_0)))
  RTSLayerHudPaintable.jcell_instance)
(define (RTSLayerHudPaintable.jsetstatic_instance value)
  (JR.clinitChain SelectionHudPaintable%) (set! RTSLayerHudPaintable.jcell_instance value))

(define (RTSLayerHudPaintable.jinit_0 this)
  (SelectionHudPaintable.jinit_0 this)
    (set-field! f_weaponProperties this (JR.send (StringUtil.jm_getInstance_0) jm_getArrayInstance_0))
    (set-field! f_rtsLayer this (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
    
    
    
    (let ()
      (let/ec jreturn (void))))
(define (RTSLayerHudPaintable.jnew_0)
  (JR.clinitChain SelectionHudPaintable%)
  (define this (new RTSLayerHudPaintable% [jclass "RTSLayerHudPaintable"]))
  (RTSLayerHudPaintable.jinit_0 this)
  this)

(define (RTSLayerHudPaintable.jm_getInstance_0)
  (JR.clinitChain SelectionHudPaintable%)
    (let ()
      (let/ec jreturn
        (jreturn (RTSLayerHudPaintable.jstatic_instance)))))



