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
  "./SelectionHudPaintable.rkt")
(lazy-require ["../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.rkt" (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/java/character/CharArrayFactory.rkt" (CharArrayFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton.rkt" (DisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/font/MyFontProcessor.rkt" (MyFontProcessor.jm_defaultCharWidth_1)])
(lazy-require ["../../../../org/allbinary/input/motion/button/CommonButtons.rkt" (CommonButtons.jm_getInstance_0)])
(lazy-require ["./RTSLayerCompositePaintable.rkt" (RTSLayerCompositePaintable.jnew_1)])
(lazy-require ["./UpgradableWideRTSLayerPaintable.rkt" (UpgradableWideRTSLayerPaintable.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "./SelectionHudPaintable.rkt"))

(define UpgradableRTSLayerHudPaintable%
  (class SelectionHudPaintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.UpgradableRTSLayerHudPaintable")
    (field [f_PERCENT JR.null])
    (field [f_rtsLayer JR.null])
    (field [f_costY 0])
    (field [f_costY1 0])
    (field [f_percentCompleteX2 0])
    (field [f_rtsLayerCompositePaintableLateInit JR.null])
    (field [f_charHeight 0])
    (field [f_charWidth 0])
    (field [f_percentComplete 0])
    (field [f_percentCompleteX 0])
    (field [f_percentCompleteArray JR.null])
    (field [f_currentTotalDigits 0])
    (define/override (jm_updateMeasurement_1 _graphics)
    (let ([_font JR.null])
      (let/ec jreturn
        (super jm_updateMeasurement_1 _graphics)
        (set! _font (JR.send _graphics jm_getFont_0))
        (JR.set-field! f_charHeight this (JR.send _font jm_getHeight_0))
        (JR.set-field! f_charWidth this (MyFontProcessor.jm_defaultCharWidth_1 _font)))))
    (define/override (jm_update_0)
    (let ([_commonButtons JR.null][_displayInfoSingleton JR.null])
      (let/ec jreturn
        (super jm_update_0)
        (set! _commonButtons (CommonButtons.jm_getInstance_0))
        (JR.set-field! f_costY this (JR.i32 (+ (JR.get-field f_y this) (JR.get-field f_STANDARD_BUTTON_SIZE _commonButtons))))
        (JR.set-field! f_costY1 this (JR.i32 (- (JR.i32 (+ (JR.get-field f_y this) (JR.get-field f_STANDARD_BUTTON_SIZE _commonButtons))) (JR.get-field f_charHeight this))))
        (JR.set-field! f_percentCompleteX2 this (JR.i32 (- (JR.i32 (+ (JR.get-field f_imageX this) (JR.get-field f_STANDARD_BUTTON_SIZE _commonButtons))) (JR.get-field f_charWidth this))))
        (set! _displayInfoSingleton (DisplayInfoSingleton.jm_getInstance_0))
        (if (> (JR.send _displayInfoSingleton jm_getLastWidth_0) 320)
            (begin
            (JR.set-field! f_rtsLayerCompositePaintableLateInit this (UpgradableWideRTSLayerPaintable.jnew_1 this)))
            (begin
            (JR.set-field! f_rtsLayerCompositePaintableLateInit this (RTSLayerCompositePaintable.jnew_1 this)))))))
    (define/override (jm_updateSelectionInfo_0)
    (let ([_rtsLayer JR.null])
      (let/ec jreturn
        (set! _rtsLayer (JR.send this jm_getRtsLayer_0))
        (JR.send (JR.get-field f_rtsLayerCompositePaintableLateInit this) jm_update_1 _rtsLayer)
        (JR.send this jm_setAnimationInterface_1 (JR.send _rtsLayer jm_getVerticleBuildAnimationInterface_0))
        (JR.send this jm_setName_1 (JR.send _rtsLayer jm_getName_0)))))
    (define/override (jm_updateInfo_0)
    (let ([_rtsLayer JR.null])
      (let/ec jreturn
        (set! _rtsLayer (JR.send this jm_getRtsLayer_0))
        (JR.set-field! f_percentComplete this (JR.send _rtsLayer jm_getPercentComplete_0))
        (if (< (JR.get-field f_percentComplete this) 10)
            (begin
            (JR.set-field! f_percentCompleteX this 32))
            (if (< (JR.get-field f_percentComplete this) 100)
            (begin
            (JR.set-field! f_percentCompleteX this 24))
            (begin
            (JR.set-field! f_percentCompleteX this 16))))
        (JR.set-field! f_percentCompleteArray this (JR.send (JR.send this jm_getPrimitiveLongUtil_0) jm_getCharArray_1 (JR.get-field f_percentComplete this)))
        (JR.set-field! f_currentTotalDigits this (JR.send (JR.send this jm_getPrimitiveLongUtil_0) jm_getCurrentTotalDigits_0)))))
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (super jm_paint_1 _graphics)
        (JR.send (JR.get-field f_rtsLayerCompositePaintableLateInit this) jm_paint_1 _graphics)
        (JR.send _graphics jm_drawChars_6 (JR.get-field f_percentCompleteArray this) 0 (JR.get-field f_currentTotalDigits this) (JR.i32 (+ (JR.get-field f_imageX this) (JR.get-field f_percentCompleteX this))) (JR.get-field f_costY this) 0)
        (JR.send _graphics jm_drawString_4 (JR.get-field f_PERCENT this) (JR.get-field f_percentCompleteX2 this) (JR.get-field f_costY this) 0)
        (JR.send (JR.send this jm_getAnimationInterface_0) jm_paintXY_3 _graphics (JR.get-field f_imageX this) (JR.get-field f_y this)))))
    (define/public (jm_setRtsLayer_1 _rtsLayer)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_rtsLayer this _rtsLayer))))
    (define/public (jm_getRtsLayer_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_rtsLayer this)))))))
(define (UpgradableRTSLayerHudPaintable.jclassValue) UpgradableRTSLayerHudPaintable%)
(JR.registerType "UpgradableRTSLayerHudPaintable" UpgradableRTSLayerHudPaintable%)

(JR.registerClass! UpgradableRTSLayerHudPaintable% SelectionHudPaintable% #f)

(define UpgradableRTSLayerHudPaintable.jcell_instance 'jnone)
(define (UpgradableRTSLayerHudPaintable.jstatic_instance)
  (JR.clinitChain SelectionHudPaintable%)
  (when (eq? UpgradableRTSLayerHudPaintable.jcell_instance 'jnone) (set! UpgradableRTSLayerHudPaintable.jcell_instance (UpgradableRTSLayerHudPaintable.jnew_0)))
  UpgradableRTSLayerHudPaintable.jcell_instance)
(define (UpgradableRTSLayerHudPaintable.jsetstatic_instance value)
  (JR.clinitChain SelectionHudPaintable%) (set! UpgradableRTSLayerHudPaintable.jcell_instance value))

(define (UpgradableRTSLayerHudPaintable.jinit_0 this)
  (SelectionHudPaintable.jinit_0 this)
    (set-field! f_PERCENT this "%")
    (set-field! f_rtsLayer this (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
    
    
    
    
    
    
    
    
    (set-field! f_percentCompleteArray this (JR.send (CharArrayFactory.jm_getInstance_0) jm_getZeroCharArray_0))
    
    (let ()
      (let/ec jreturn (void))))
(define (UpgradableRTSLayerHudPaintable.jnew_0)
  (JR.clinitChain SelectionHudPaintable%)
  (define this (new UpgradableRTSLayerHudPaintable% [jclass "UpgradableRTSLayerHudPaintable"]))
  (UpgradableRTSLayerHudPaintable.jinit_0 this)
  this)

(define (UpgradableRTSLayerHudPaintable.jm_getInstance_0)
  (JR.clinitChain SelectionHudPaintable%)
    (let ()
      (let/ec jreturn
        (jreturn (UpgradableRTSLayerHudPaintable.jstatic_instance)))))



