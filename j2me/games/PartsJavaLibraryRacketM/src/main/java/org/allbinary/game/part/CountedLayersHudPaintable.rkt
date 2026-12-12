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
;; package org.allbinary.game.part

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/graphics/font/UpdateMyFontInterface.rkt"
  "../../../../org/allbinary/graphics/paint/PaintableInterface.rkt")
(lazy-require ["../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton.rkt" (DisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/font/MyFontProcessor.rkt" (MyFontProcessor.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/font/UpdateMyFontProcessor.rkt" (UpdateMyFontProcessor.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/graphics/paint/PaintableInterface.rkt"))
(provide (all-from-out "../../../../org/allbinary/graphics/font/UpdateMyFontInterface.rkt"))

(define CountedLayersHudPaintable%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.part.CountedLayersHudPaintable")
    (field [f_displayInfoSingleton JR.null])
    (field [f_partInterfaceArray JR.null])
    (field [f_countedTotalStringColor 0])
    (field [f_countedPartsBorder 0])
    (field [f_startIndex 0])
    (field [f_dropSize 0])
    (field [f_myFontProcessor JR.null])
    (field [f_height 0])
    (define/public (jm_updateMeasurement_1 _graphics)
    (let ([_font JR.null][_XXString JR.null])
      (let/ec jreturn
        (set! _font (JR.send _graphics jm_getFont_0))
        (JR.set-field! f_height this (JR.send _font jm_getHeight_0))
        (when (> (JR.get-field f_dropSize this) (JR.send _font jm_getHeight_0))
            (begin
            (JR.set-field! f_height this (JR.get-field f_dropSize this))))
        (when (= (CountedLayersHudPaintable.jstatic_XXStringWidth) 0)
            (begin
            (set! _XXString "XX")
            (set! CountedLayersHudPaintable.jcell_XXStringWidth (JR.send _font jm_stringWidth_1 _XXString))))
        (JR.set-field! f_myFontProcessor this (MyFontProcessor.jm_getInstance_0)))))
    (define/public (jm_paint_1 _graphics)
    (let ([_lastWidth JR.null][_widthEdge JR.null][_size JR.null][_count JR.null][_y JR.null][_countedLayerInterfaceFactory JR.null][_pickedUpLayerInterfaceFactoryInterface JR.null][_layerInterface JR.null][_charArray JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_myFontProcessor this) jm_process_1 _graphics)
        (set! _lastWidth (JR.send (JR.get-field f_displayInfoSingleton this) jm_getLastWidth_0))
        (set! _widthEdge (JR.i32 (- _lastWidth (JR.get-field f_dropSize this))))
        (set! _size (JR.length (JR.get-field f_partInterfaceArray this)))
        (set! _count 0)
        (set! _y 0)
        (set! _countedLayerInterfaceFactory JR.null)
        (set! _pickedUpLayerInterfaceFactoryInterface JR.null)
        (set! _layerInterface JR.null)
        (set! _charArray JR.null)
        (begin
            (set! _index (JR.get-field f_startIndex this))
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _countedLayerInterfaceFactory (vector-ref (JR.get-field f_partInterfaceArray this) _index))
            (when (> (JR.send _countedLayerInterfaceFactory jm_getTotal_0) 0)
                (begin
                (set! _pickedUpLayerInterfaceFactoryInterface (JR.send _countedLayerInterfaceFactory jm_getCountedPickedUpLayerInterfaceFactory_0))
                (set! _layerInterface (JR.send _pickedUpLayerInterfaceFactoryInterface jm_getIconLayer_0))
                (set! _y (JR.i32 (+ 40 (JR.i32 (* _count (JR.get-field f_height this))))))
                (JR.send _layerInterface jm_setPosition_3 _widthEdge _y (JR.send _layerInterface jm_getZP_0))
                (JR.send _layerInterface jm_paint_1 _graphics)
                (JR.send _graphics jm_setColor_1 (JR.get-field f_countedTotalStringColor this))
                (JR.send _countedLayerInterfaceFactory jm_paint_1 _graphics)
                (set! _charArray (JR.send _countedLayerInterfaceFactory jm_getTotalString_0))
                (JR.send _graphics jm_drawChars_6 _charArray 0 (JR.length _charArray) (JR.i32 (- _widthEdge (JR.send _countedLayerInterfaceFactory jm_getXOffset_0))) _y 0)
                (set! _count (JR.i32 (+ _count 1))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (when (> _count 0)
            (begin
            (JR.send _graphics jm_setColor_1 (JR.get-field f_countedPartsBorder this))
            (JR.send _graphics jm_drawRect_4 (JR.i32 (- _lastWidth (JR.i32 (+ (CountedLayersHudPaintable.jstatic_XXStringWidth) (JR.get-field f_dropSize this))))) 40 (JR.i32 (+ (CountedLayersHudPaintable.jstatic_XXStringWidth) (JR.get-field f_dropSize this))) (JR.i32 (+ (JR.i32 (* _count (JR.get-field f_height this))) 3))))))))
    (define/public (jm_paintThreed_1 _graphics)
    (let ()
      (let/ec jreturn (void))))))
(define (CountedLayersHudPaintable.jclassValue) CountedLayersHudPaintable%)
(JR.registerType "CountedLayersHudPaintable" CountedLayersHudPaintable%)

(define CountedLayersHudPaintable.jcell_XXStringWidth 'jnone)
(define (CountedLayersHudPaintable.jstatic_XXStringWidth)
  (when (eq? CountedLayersHudPaintable.jcell_XXStringWidth 'jnone) (set! CountedLayersHudPaintable.jcell_XXStringWidth 0))
  CountedLayersHudPaintable.jcell_XXStringWidth)
(define (CountedLayersHudPaintable.jsetstatic_XXStringWidth value) (set! CountedLayersHudPaintable.jcell_XXStringWidth value))

(define (CountedLayersHudPaintable.jinit_5 this _partInterfaceArray _dropSize _startIndex _countedTotalStringColor _countedPartsBorder)
    (set-field! f_displayInfoSingleton this (DisplayInfoSingleton.jm_getInstance_0))
    
    
    
    
    
    (set-field! f_myFontProcessor this (UpdateMyFontProcessor.jnew_1 this))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_partInterfaceArray this _partInterfaceArray)
        (JR.set-field! f_startIndex this _startIndex)
        (JR.set-field! f_countedTotalStringColor this _countedTotalStringColor)
        (JR.set-field! f_countedPartsBorder this _countedPartsBorder)
        (JR.set-field! f_dropSize this _dropSize))))
(define (CountedLayersHudPaintable.jnew_5 _partInterfaceArray _dropSize _startIndex _countedTotalStringColor _countedPartsBorder)
  (define this (new CountedLayersHudPaintable% [jclass "CountedLayersHudPaintable"]))
  (CountedLayersHudPaintable.jinit_5 this _partInterfaceArray _dropSize _startIndex _countedTotalStringColor _countedPartsBorder)
  this)



