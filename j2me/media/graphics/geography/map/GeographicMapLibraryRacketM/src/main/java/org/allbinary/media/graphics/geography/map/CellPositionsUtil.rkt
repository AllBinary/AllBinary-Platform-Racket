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
;; package org.allbinary.media.graphics.geography.map

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListS.rkt" (BasicArrayListS.jnew_1)])
(provide (all-defined-out))

(define CellPositionsUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.CellPositionsUtil")
    (field [f_reusableSingleThreadedSurroundingList JR.null])
    (field [f_surroundArray JR.null])
    (define/public (jm_getAll_5 _geographicMapInterface _topRightGeographicMapCellPosition _columns _rows _reusableList)
    (let ([_geographicMapCellPositionFactory JR.null][_lastColumn JR.null][_lastRow JR.null][_geographicMapCellPosition JR.null][_columnIndex JR.null][_rowIndex JR.null])
      (let/ec jreturn
        (JR.send _reusableList jm_clear_0)
        (set! _geographicMapCellPositionFactory (JR.send _geographicMapInterface jm_getGeographicMapCellPositionFactory_0))
        (set! _lastColumn (JR.i32 (+ (JR.send _topRightGeographicMapCellPosition jm_getColumn_0) _columns)))
        (set! _lastRow (JR.i32 (+ (JR.send _topRightGeographicMapCellPosition jm_getRow_0) _rows)))
        (when (or (and (> _columns 1) (> _lastColumn (JR.send (JR.send _geographicMapInterface jm_getAllBinaryTiledLayer_0) jm_getColumns_0))) (and (> _rows 1) (> _lastRow (JR.send (JR.send _geographicMapInterface jm_getAllBinaryTiledLayer_0) jm_getRows_0))))
            (begin
            (jreturn _reusableList)))
        (begin
            (set! _rowIndex 0)
            (let/ec jbreak (let jloop () (when (< _rowIndex _rows)
                (let/ec jcontinue
            (begin
                (set! _columnIndex 0)
                (let/ec jbreak (let jloop () (when (< _columnIndex _columns)
                    (let/ec jcontinue
                (set! _geographicMapCellPosition (JR.send _geographicMapCellPositionFactory jm_getAt_2 (JR.i32 (+ (JR.send _topRightGeographicMapCellPosition jm_getColumn_0) _columnIndex)) (JR.i32 (+ (JR.send _topRightGeographicMapCellPosition jm_getRow_0) _rowIndex))))
                (JR.send _reusableList jm_add_1 _geographicMapCellPosition))
                    (set! _columnIndex (JR.i32 (+ _columnIndex 1))) (jloop))))))
                (set! _rowIndex (JR.i32 (+ _rowIndex 1))) (jloop)))))
        (jreturn _reusableList))))
    (define/public (jm_getAllSurrounding_3 _geographicMapInterface _occupyList _reusableList)
    (let ([_layerGeographicMapCellPosition JR.null][_surroundingGeographicMapCellPositionList JR.null][_geographicMapCellPosition JR.null][_index2 JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send _reusableList jm_clear_0)
        (begin
            (set! _index (JR.i32 (- (JR.send _occupyList jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _layerGeographicMapCellPosition (JR.send _occupyList jm_get_1 _index))
            (set! _surroundingGeographicMapCellPositionList (JR.send this jm_getAllSurroundingAt_3 _geographicMapInterface _layerGeographicMapCellPosition (JR.get-field f_reusableSingleThreadedSurroundingList this)))
            (begin
                (set! _index2 (JR.i32 (- (JR.send _surroundingGeographicMapCellPositionList jm_size_0) 1)))
                (let/ec jbreak (let jloop () (when (>= _index2 0)
                    (let/ec jcontinue
                (set! _geographicMapCellPosition (JR.send _surroundingGeographicMapCellPositionList jm_get_1 _index2))
                (when (and (not (JR.send _reusableList jm_contains_1 _geographicMapCellPosition)) (not (JR.send _occupyList jm_contains_1 _geographicMapCellPosition)))
                    (begin
                    (JR.send _reusableList jm_add_1 _geographicMapCellPosition))))
                    (set! _index2 (JR.i32 (- _index2 1))) (jloop))))))
                (set! _index (JR.i32 (- _index 1))) (jloop)))))
        (jreturn _reusableList))))
    (define/public (jm_getAllSurroundingAt_3 _geographicMapInterface _layerGeographicMapCellPosition _reusableSurroundingList)
    (let ([_geographicMapCellPositionFactory JR.null][_tiledLayer JR.null][_row JR.null][_column JR.null][_geographicMapCellPosition JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send _reusableSurroundingList jm_clear_0)
        (set! _geographicMapCellPositionFactory (JR.send _geographicMapInterface jm_getGeographicMapCellPositionFactory_0))
        (set! _tiledLayer (JR.send _geographicMapInterface jm_getAllBinaryTiledLayer_0))
        (set! _row 0)
        (set! _column 0)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index 8)
                (let/ec jcontinue
            (set! _column (JR.i32 (+ (JR.send _layerGeographicMapCellPosition jm_getColumn_0) (vector-ref (vector-ref (JR.get-field f_surroundArray this) _index) 0))))
            (set! _row (JR.i32 (+ (JR.send _layerGeographicMapCellPosition jm_getRow_0) (vector-ref (vector-ref (JR.get-field f_surroundArray this) _index) 1))))
            (when (JR.send _tiledLayer jm_isOnTileLayer_2 _column _row)
                (begin
                (set! _geographicMapCellPosition (JR.send _geographicMapCellPositionFactory jm_getAt_2 _column _row))
                (JR.send _reusableSurroundingList jm_add_1 _geographicMapCellPosition))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _reusableSurroundingList))))))
(define (CellPositionsUtil.jclassValue) CellPositionsUtil%)
(JR.registerType "CellPositionsUtil" CellPositionsUtil%)

(define CellPositionsUtil.jcell_instance 'jnone)
(define (CellPositionsUtil.jstatic_instance)
  (when (eq? CellPositionsUtil.jcell_instance 'jnone) (set! CellPositionsUtil.jcell_instance (CellPositionsUtil.jnew_0)))
  CellPositionsUtil.jcell_instance)
(define (CellPositionsUtil.jsetstatic_instance value) (set! CellPositionsUtil.jcell_instance value))

(define (CellPositionsUtil.jinit_0 this)
    (set-field! f_reusableSingleThreadedSurroundingList this (BasicArrayListS.jnew_1 8))
    (set-field! f_surroundArray this (vector (JR.typedArray #\I (vector (JR.i32 (- 1)) (JR.i32 (- 1)))) (JR.typedArray #\I (vector 0 (JR.i32 (- 1)))) (JR.typedArray #\I (vector 1 (JR.i32 (- 1)))) (JR.typedArray #\I (vector (JR.i32 (- 1)) 1)) (JR.typedArray #\I (vector 0 1)) (JR.typedArray #\I (vector 1 1)) (JR.typedArray #\I (vector 1 0)) (JR.typedArray #\I (vector (JR.i32 (- 1)) 0))))
  (void))
(define (CellPositionsUtil.jnew_0)
  (define this (new CellPositionsUtil% [jclass "CellPositionsUtil"]))
  (CellPositionsUtil.jinit_0 this)
  this)

(define (CellPositionsUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (CellPositionsUtil.jstatic_instance)))))



