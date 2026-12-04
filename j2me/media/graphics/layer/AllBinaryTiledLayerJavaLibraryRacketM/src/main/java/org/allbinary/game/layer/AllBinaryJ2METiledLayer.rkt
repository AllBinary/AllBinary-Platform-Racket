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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/Integer.rkt"
  "./AllBinaryTiledLayer.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/Font.rkt" (Font.jm_getFont_3 Font.jstatic_FACE_SYSTEM Font.jstatic_STYLE_PLAIN)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./AllBinaryTiledLayer.rkt"))

(define AllBinaryJ2METiledLayer%
  (class AllBinaryTiledLayer%
    (super-new)
    (field [f_tiledLayerP JR.null])
    (field [f_debugColor 0])
    (field [f_font2 JR.null])
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (send (get-field f_tiledLayerP this) jm_paint_1 _graphics))))
    (define/public (jm_paintDebug_1 _graphics)
    (let ([_font JR.null][_x JR.null][_y JR.null][_firstColumn JR.null][_firstRow JR.null][_totalColumns JR.null][_totalRows JR.null][_x0 JR.null][_tile JR.null][_tileHeight JR.null][_tileWidth JR.null][_commonSeps JR.null][_stringMaker JR.null][_columnIndex JR.null][_rowIndex JR.null])
      (let/ec jreturn
        (set! _font (send _graphics jm_getFont_0))
        (send _graphics jm_setFont_1 (get-field f_font2 this))
        (send _graphics jm_setColor_1 (get-field f_debugColor this))
        (set! _x (send (get-field f_tiledLayerP this) jm_getX_0))
        (set! _y (send (get-field f_tiledLayerP this) jm_getY_0))
        (set! _firstColumn 0)
        (set! _firstRow 0)
        (set! _totalColumns (send (get-field f_tiledLayerP this) jm_getColumns_0))
        (set! _totalRows (send (get-field f_tiledLayerP this) jm_getRows_0))
        (set! _x0 _x)
        (set! _tile 0)
        (set! _tileHeight (send (get-field f_tiledLayerP this) jm_getCellHeight_0))
        (set! _tileWidth (send (get-field f_tiledLayerP this) jm_getCellWidth_0))
        (set! _commonSeps (CommonSeps.jm_getInstance_0))
        (set! _stringMaker (StringMaker.jnew_0))
        (begin
            (set! _rowIndex _firstRow)
            (let/ec jbreak (let jloop () (when (< _rowIndex _totalRows)
                (let/ec jcontinue
            (set! _x _x0)
            (begin
                (set! _columnIndex _firstColumn)
                (let/ec jbreak (let jloop () (when (< _columnIndex _totalColumns)
                    (let/ec jcontinue
                (set! _tile (send (get-field f_tiledLayerP this) jm_getCell_2 _columnIndex _rowIndex))
                (when (< _tile 0)
                    (begin
                    (set! _tile (send (get-field f_tiledLayerP this) jm_getAnimatedTile_1 _tile))))
                (when (= _tile 0)
                    (begin
                    (jcontinue (void))))
                (set! _tile (JR.i32 (- _tile 1)))
                (send _stringMaker jm_delete_2 0 (send _stringMaker jm_length_0))
                (send _graphics jm_drawString_4 (send (send (send (send (send (send _stringMaker jm_appendint_1 _columnIndex) jm_append_1 (get-field f_COMMA _commonSeps)) jm_appendint_1 _rowIndex) jm_append_1 (get-field f_COLON _commonSeps)) jm_appendint_1 _tile) jm_toString_0) (JR.i32 (+ _x 5)) (JR.i32 (+ _y 10)) 0))
                    (set! _columnIndex (JR.i32 (+ _columnIndex 1)))
                    (set! _x (JR.i32 (+ _x _tileWidth))) (jloop))))))
                (set! _rowIndex (JR.i32 (+ _rowIndex 1)))
                (set! _y (JR.i32 (+ _y _tileHeight))) (jloop)))))
        (send _graphics jm_setFont_1 _font))))
    (define/override (jm_moveDXY_2 _dx _dy)
    (let ()
      (let/ec jreturn
        (send (get-field f_tiledLayerP this) jm_move_2 _dx _dy)
        (super jm_moveDXY_2 (JR.i32 (- _dx)) (JR.i32 (- _dy))))))
    (define/override (jm_setPosition_3 _x _y _z)
    (let ()
      (let/ec jreturn
        (send (get-field f_tiledLayerP this) jm_setPosition_2 _x _y)
        (super jm_setPosition_3 (JR.i32 (- _x)) (JR.i32 (- _y)) _z))))
    (define/public (jm_getTiledLayer_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_tiledLayerP this)))))
    (define/override (jm_getCellWidth_0)
    (let ()
      (let/ec jreturn
        (jreturn (send (get-field f_tiledLayerP this) jm_getCellWidth_0)))))
    (define/override (jm_getCellHeight_0)
    (let ()
      (let/ec jreturn
        (jreturn (send (get-field f_tiledLayerP this) jm_getCellHeight_0)))))
    (define/override (jm_getCell_2 _col _row)
    (let ()
      (let/ec jreturn
        (jreturn (send (get-field f_tiledLayerP this) jm_getCell_2 _col _row)))))
    (define/override (jm_getColumns_0)
    (let ()
      (let/ec jreturn
        (jreturn (send (get-field f_tiledLayerP this) jm_getColumns_0)))))
    (define/override (jm_getRows_0)
    (let ()
      (let/ec jreturn
        (jreturn (send (get-field f_tiledLayerP this) jm_getRows_0)))))
    (define/override (jm_setCell_3 _col _row _index)
    (let ()
      (let/ec jreturn
        (send (get-field f_tiledLayerP this) jm_setCell_3 _col _row _index))))
    (define/override (jm_getAnimatedTile_1 _animationTileIndex)
    (let ()
      (let/ec jreturn
        (jreturn (send (get-field f_tiledLayerP this) jm_getAnimatedTile_1 _animationTileIndex)))))))
(define (AllBinaryJ2METiledLayer.jclassValue) AllBinaryJ2METiledLayer%)

(JR.registerClass! AllBinaryJ2METiledLayer% AllBinaryTiledLayer% #f)

(define (AllBinaryJ2METiledLayer.jinit_4 this _dataId _tiledLayer _mapTwoDArray _debugColor)
  (AllBinaryTiledLayer.jinit_5 this _dataId (send _tiledLayer jm_getWidth_0) (send _tiledLayer jm_getHeight_0) (send _tiledLayer jm_getCellWidth_0) (send _tiledLayer jm_getCellHeight_0))
    
    
    (set-field! f_font2 this (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_PLAIN) 4))
    (let ()
      (let/ec jreturn
        (void)
        (set-field! f_tiledLayerP this _tiledLayer)
        (set-field! f_debugColor this _debugColor)
        (send this jm_setCells_1 _mapTwoDArray))))
(define (AllBinaryJ2METiledLayer.jnew_4 _dataId _tiledLayer _mapTwoDArray _debugColor)
  (JR.clinitChain AllBinaryTiledLayer%)
  (define this (new AllBinaryJ2METiledLayer% [jclass "AllBinaryJ2METiledLayer"]))
  (AllBinaryJ2METiledLayer.jinit_4 this _dataId _tiledLayer _mapTwoDArray _debugColor)
  this)



