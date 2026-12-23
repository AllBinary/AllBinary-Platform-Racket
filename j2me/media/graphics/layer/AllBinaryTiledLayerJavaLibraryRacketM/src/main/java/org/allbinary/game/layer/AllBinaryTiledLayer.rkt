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
  "../../../../org/allbinary/graphics/paint/PaintableInterface.rkt"
  "../../../../org/allbinary/layer/Layer.rkt"
  "../../../../org/allbinary/layer/NamedInterface.rkt"
  "../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/layer/Layer.rkt"))
(provide (all-from-out "../../../../org/allbinary/layer/NamedInterface.rkt"))
(provide (all-from-out "../../../../org/allbinary/graphics/paint/PaintableInterface.rkt"))

(define AllBinaryTiledLayer%
  (class Layer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.AllBinaryTiledLayer")
    (field [f_cellWidth 0])
    (field [f_cellHeight 0])
    (field [f_halfWidth 0])
    (field [f_halfHeight 0])
    (field [f_halfCellWidth 0])
    (field [f_halfCellHeight 0])
    (field [f_dataId JR.null])
    (define/public (jm_setCells_1 _mapTwoDArray)
    (let ([_stringBuffer JR.null][_rows JR.null][_columns JR.null][_row JR.null][_col JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "Start: r: ")
        (JR.send _stringBuffer jm_appendint_1 (JR.length _mapTwoDArray))
        (JR.send _stringBuffer jm_append_1 " c: ")
        (JR.send _stringBuffer jm_appendint_1 (JR.length (vector-ref _mapTwoDArray 0)))
        (JR.send _stringBuffer jm_append_1 " rows: ")
        (JR.send _stringBuffer jm_appendint_1 (JR.send this jm_getRows_0))
        (JR.send _stringBuffer jm_append_1 " columns: ")
        (JR.send _stringBuffer jm_appendint_1 (JR.send this jm_getColumns_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "setCells")
        (set! _rows (JR.send this jm_getRows_0))
        (set! _columns (JR.send this jm_getColumns_0))
        (begin
            (set! _col 0)
            (let/ec jbreak (let jloop () (when (< _col _columns)
                (let/ec jcontinue
            (begin
                (set! _row 0)
                (let/ec jbreak (let jloop () (when (< _row _rows)
                    (let/ec jcontinue
                (JR.send this jm_setCell_3 _col _row (vector-ref (vector-ref _mapTwoDArray _row) _col)))
                    (set! _row (JR.i32 (+ _row 1))) (jloop))))))
                (set! _col (JR.i32 (+ _col 1))) (jloop))))))))
    (define/public (jm_updateCells_3 _mapTwoDArray _fromTileId _toTileId)
    (let ([_rows JR.null][_columns JR.null][_row JR.null][_col JR.null])
      (let/ec jreturn
        (set! _rows (JR.send this jm_getRows_0))
        (set! _columns (JR.send this jm_getColumns_0))
        (begin
            (set! _col 0)
            (let/ec jbreak (let jloop () (when (< _col _columns)
                (let/ec jcontinue
            (begin
                (set! _row 0)
                (let/ec jbreak (let jloop () (when (< _row _rows)
                    (let/ec jcontinue
                (when (= _fromTileId (vector-ref (vector-ref _mapTwoDArray _row) _col))
                    (begin
                    (vector-set! (vector-ref _mapTwoDArray _row) _col _toTileId)
                    (JR.send this jm_setCell_3 _col _row (vector-ref (vector-ref _mapTwoDArray _row) _col)))))
                    (set! _row (JR.i32 (+ _row 1))) (jloop))))))
                (set! _col (JR.i32 (+ _col 1))) (jloop))))))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.javaClass this)))))
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_paintThreed_1 _graphics)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getX2_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (+ (JR.get-field f_x this) (JR.send this jm_getWidth_0)))))))
    (define/public (jm_getY2_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (+ (JR.get-field f_y this) (JR.send this jm_getHeight_0)))))))
    (define/public (jm_getZ2_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.castIntegral 'INT (JR.i64 (+ (JR.get-field f_z this) (JR.send this jm_getDepth_0))))))))
    (define/public (jm_getCellWidth_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_cellWidth this)))))
    (define/public (jm_getCellHeight_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_cellHeight this)))))
    (define/public (jm_getCell_2 _col _row)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (- 1))))))
    (define/public (jm_getColumns_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (- 1))))))
    (define/public (jm_getRows_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (- 1))))))
    (define/public (jm_setCell_3 _col _row _tileIndex)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getHalfWidth_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_halfWidth this)))))
    (define/public (jm_getHalfHeight_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_halfHeight this)))))
    (define/public (jm_getDataId_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_dataId this)))))
    (define/public (jm_getHalfCellWidth_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_halfCellWidth this)))))
    (define/public (jm_getHalfCellHeight_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_halfCellHeight this)))))
    (define/public (jm_isOnTileLayer_2 _column _row)
    (let ()
      (let/ec jreturn
        (if (and (and (and (> (JR.send this jm_getColumns_0) _column) (> (JR.send this jm_getRows_0) _row)) (>= _row 0)) (>= _column 0))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_getAnimatedTile_1 _animationTileIndex)
    (let ()
      (let/ec jreturn
        (jreturn _animationTileIndex))))))
(define (AllBinaryTiledLayer.jclassValue) AllBinaryTiledLayer%)
(JR.registerType "AllBinaryTiledLayer" AllBinaryTiledLayer%)

(JR.registerClass! AllBinaryTiledLayer% Layer% #f)

(define (AllBinaryTiledLayer.jinit_5 this _dataId _width _height _cellWidth _cellHeight)
  (Layer.jinit_2 this 0 0)
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_dataId this _dataId)
        (JR.send this jm_setLayerWidth_1 _width)
        (JR.send this jm_setLayerHeight_1 _height)
        (send this jm_setPosition_3 0 0 0)
        (JR.set-field! f_cellWidth this _cellWidth)
        (JR.set-field! f_cellHeight this _cellHeight)
        (JR.set-field! f_halfWidth this (arithmetic-shift (JR.send this jm_getWidth_0) (- (bitwise-and 1 31))))
        (JR.set-field! f_halfHeight this (arithmetic-shift (JR.send this jm_getHeight_0) (- (bitwise-and 1 31))))
        (JR.set-field! f_halfCellWidth this (arithmetic-shift _cellWidth (- (bitwise-and 1 31))))
        (JR.set-field! f_halfCellHeight this (arithmetic-shift _cellHeight (- (bitwise-and 1 31)))))))
(define (AllBinaryTiledLayer.jnew_5 _dataId _width _height _cellWidth _cellHeight)
  (JR.clinitChain Layer%)
  (define this (new AllBinaryTiledLayer% [jclass "AllBinaryTiledLayer"]))
  (AllBinaryTiledLayer.jinit_5 this _dataId _width _height _cellWidth _cellHeight)
  this)



