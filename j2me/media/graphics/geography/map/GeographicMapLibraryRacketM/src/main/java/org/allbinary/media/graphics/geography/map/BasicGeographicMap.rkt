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
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/lang/Integer.rkt"
  "./SimpleGeographicMap.rkt"
  "./GeographicMapInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/math/MathUtil.rkt" (MathUtil.jm_getInstance_0)])
(lazy-require ["./SimpleGeographicMapCellPositionFactory.rkt" (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)])
(provide (all-defined-out))
(provide (all-from-out "./SimpleGeographicMap.rkt"))
(provide (all-from-out "./GeographicMapInterface.rkt"))

(define BasicGeographicMap%
  (class SimpleGeographicMap%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.BasicGeographicMap")
    (field [f_mathUtil JR.null])
    (field [f_geographicMapCellPositionFactory JR.null])
    (field [f_geographicMapCellPositionFactoryInterface JR.null])
    (define/public (jm_getCellPosition_2 _direction _oldGeographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (let ([jswitch _direction]) (let/ec jbreak (letrec (
        [jcase1 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_geographicMapCellPositionFactory this) jm_getAt_2 (JR.i32 (- (JR.send _oldGeographicMapCellPosition jm_getColumn_0) 1)) (JR.send _oldGeographicMapCellPosition jm_getRow_0))) (jcase2))]
        [jcase2 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_geographicMapCellPositionFactory this) jm_getAt_2 (JR.i32 (+ (JR.send _oldGeographicMapCellPosition jm_getColumn_0) 1)) (JR.send _oldGeographicMapCellPosition jm_getRow_0))) (jcase3))]
        [jcase3 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_geographicMapCellPositionFactory this) jm_getAt_2 (JR.send _oldGeographicMapCellPosition jm_getColumn_0) (JR.i32 (- (JR.send _oldGeographicMapCellPosition jm_getRow_0) 1)))) (jcase4))]
        [jcase4 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_geographicMapCellPositionFactory this) jm_getAt_2 (JR.send _oldGeographicMapCellPosition jm_getColumn_0) (JR.i32 (+ (JR.send _oldGeographicMapCellPosition jm_getRow_0) 1)))) (jcase5))]
        [jcase5 (lambda () (void)
                (raise (JR.newException "Exception" "Only Four Directions")))]) (cond
        [(or (equal? jswitch 0)) (jcase1)]
        [(or (equal? jswitch 1)) (jcase2)]
        [(or (equal? jswitch 2)) (jcase3)]
        [(or (equal? jswitch 3)) (jcase4)] [else (jcase5)])))))))
    (define/public (jm_getCellPositionNoThrow_2 _direction _oldGeographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (let ([jswitch _direction]) (let/ec jbreak (letrec (
        [jcase1 (lambda () (void)
                (if (>= (JR.i32 (- (JR.send _oldGeographicMapCellPosition jm_getColumn_0) 1)) 0)
                    (begin
                    (jreturn (JR.send (JR.get-field f_geographicMapCellPositionFactory this) jm_getAt_2 (JR.i32 (- (JR.send _oldGeographicMapCellPosition jm_getColumn_0) 1)) (JR.send _oldGeographicMapCellPosition jm_getRow_0))))
                    (begin
                    (jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))) (jcase2))]
        [jcase2 (lambda () (void)
                (if (< (JR.i32 (+ (JR.send _oldGeographicMapCellPosition jm_getColumn_0) 1)) (JR.send (JR.send this jm_getAllBinaryTiledLayer_0) jm_getColumns_0))
                    (begin
                    (jreturn (JR.send (JR.get-field f_geographicMapCellPositionFactory this) jm_getAt_2 (JR.i32 (+ (JR.send _oldGeographicMapCellPosition jm_getColumn_0) 1)) (JR.send _oldGeographicMapCellPosition jm_getRow_0))))
                    (begin
                    (jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))) (jcase3))]
        [jcase3 (lambda () (void)
                (if (>= (JR.i32 (- (JR.send _oldGeographicMapCellPosition jm_getRow_0) 1)) 0)
                    (begin
                    (jreturn (JR.send (JR.get-field f_geographicMapCellPositionFactory this) jm_getAt_2 (JR.send _oldGeographicMapCellPosition jm_getColumn_0) (JR.i32 (- (JR.send _oldGeographicMapCellPosition jm_getRow_0) 1)))))
                    (begin
                    (jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))) (jcase4))]
        [jcase4 (lambda () (void)
                (if (< (JR.i32 (+ (JR.send _oldGeographicMapCellPosition jm_getRow_0) 1)) (JR.send (JR.send this jm_getAllBinaryTiledLayer_0) jm_getRows_0))
                    (begin
                    (jreturn (JR.send (JR.get-field f_geographicMapCellPositionFactory this) jm_getAt_2 (JR.send _oldGeographicMapCellPosition jm_getColumn_0) (JR.i32 (+ (JR.send _oldGeographicMapCellPosition jm_getRow_0) 1)))))
                    (begin
                    (jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))) (jcase5))]
        [jcase5 (lambda () (void)
                (jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))]) (cond
        [(or (equal? jswitch 0)) (jcase1)]
        [(or (equal? jswitch 1)) (jcase2)]
        [(or (equal? jswitch 2)) (jcase3)]
        [(or (equal? jswitch 3)) (jcase4)] [else (jcase5)])))))))
    (define/public (jm_isOfFourDirections_2 _oldGeographicMapCellPosition _newGeographicMapCellPosition)
    (let ([_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index 4)
                (let/ec jcontinue
            (when (eq? _newGeographicMapCellPosition (JR.send this jm_getCellPositionNoThrow_2 _index _oldGeographicMapCellPosition))
                (begin
                (jreturn #t))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn #f))))
    (define/public (jm_getCellPositionAtXY_2 _x _y)
    (let ([_allBinaryTiledLayer JR.null][_i_column JR.null][_i_row JR.null])
      (let/ec jreturn
        (set! _allBinaryTiledLayer (JR.send this jm_getAllBinaryTiledLayer_0))
        (set! _i_column (JR.send (JR.get-field f_mathUtil this) jm_abs_1 (JR.idiv _x (JR.send _allBinaryTiledLayer jm_getCellHeight_0))))
        (set! _i_row (JR.send (JR.get-field f_mathUtil this) jm_abs_1 (JR.idiv _y (JR.send _allBinaryTiledLayer jm_getCellWidth_0))))
        (jreturn (JR.send (JR.get-field f_geographicMapCellPositionFactory this) jm_getAt_2 _i_column _i_row)))))
    (define/public (jm_getCellPositionAtXYNoThrow_2 _x _y)
    (let ([_allBinaryTiledLayer JR.null][_i_column JR.null][_i_row JR.null])
      (let/ec jreturn
        (set! _allBinaryTiledLayer (JR.send this jm_getAllBinaryTiledLayer_0))
        (set! _i_column (JR.send (JR.get-field f_mathUtil this) jm_abs_1 (JR.idiv _x (JR.send _allBinaryTiledLayer jm_getCellHeight_0))))
        (set! _i_row (JR.send (JR.get-field f_mathUtil this) jm_abs_1 (JR.idiv _y (JR.send _allBinaryTiledLayer jm_getCellWidth_0))))
        (if (and (> (JR.send _allBinaryTiledLayer jm_getColumns_0) _i_column) (> (JR.send _allBinaryTiledLayer jm_getRows_0) _i_row))
            (begin
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))))])
                (jreturn (JR.send (JR.get-field f_geographicMapCellPositionFactory this) jm_getAt_2 _i_column _i_row))))
            (begin
            (jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))))
    (define/public (jm_isOnMap_1 _geographicMapCellPosition)
    (let ([_allBinaryTiledLayer JR.null][_i_column JR.null][_i_row JR.null])
      (let/ec jreturn
        (set! _allBinaryTiledLayer (JR.send this jm_getAllBinaryTiledLayer_0))
        (set! _i_column (JR.send _geographicMapCellPosition jm_getColumn_0))
        (set! _i_row (JR.send _geographicMapCellPosition jm_getRow_0))
        (if (and (> (JR.send _allBinaryTiledLayer jm_getColumns_0) _i_column) (> (JR.send _allBinaryTiledLayer jm_getRows_0) _i_row))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_getCellPositionAtNoThrow_5 _x _y _x2 _y2 _geographicMapCellPositionList)
    (let ([_allBinaryTiledLayer JR.null][_i_columnMin JR.null][_i_rowMin JR.null][_i_columnMax JR.null][_i_rowMax JR.null][_rowIndex JR.null][_columnIndex JR.null])
      (let/ec jreturn
        (JR.send _geographicMapCellPositionList jm_clear_0)
        (set! _allBinaryTiledLayer (JR.send this jm_getAllBinaryTiledLayer_0))
        (set! _i_columnMin (JR.send (JR.get-field f_mathUtil this) jm_abs_1 (JR.idiv _x (JR.send _allBinaryTiledLayer jm_getCellHeight_0))))
        (set! _i_rowMin (JR.send (JR.get-field f_mathUtil this) jm_abs_1 (JR.idiv _y (JR.send _allBinaryTiledLayer jm_getCellWidth_0))))
        (set! _i_columnMax (JR.i32 (+ (JR.send (JR.get-field f_mathUtil this) jm_abs_1 (JR.idiv _x2 (JR.send _allBinaryTiledLayer jm_getCellHeight_0))) 1)))
        (set! _i_rowMax (JR.i32 (+ (JR.send (JR.get-field f_mathUtil this) jm_abs_1 (JR.idiv _y2 (JR.send _allBinaryTiledLayer jm_getCellWidth_0))) 1)))
        (begin
            (set! _columnIndex _i_columnMin)
            (let/ec jbreak (let jloop () (when (< _columnIndex _i_columnMax)
                (let/ec jcontinue
            (begin
                (set! _rowIndex _i_rowMin)
                (let/ec jbreak (let jloop () (when (< _rowIndex _i_rowMax)
                    (let/ec jcontinue
                (when (and (> (JR.send _allBinaryTiledLayer jm_getColumns_0) _columnIndex) (> (JR.send _allBinaryTiledLayer jm_getRows_0) _rowIndex))
                    (begin
                    (JR.send _geographicMapCellPositionList jm_add_1 (JR.send (JR.get-field f_geographicMapCellPositionFactory this) jm_getAt_2 _columnIndex _rowIndex)))))
                    (set! _rowIndex (JR.i32 (+ _rowIndex 1))) (jloop))))))
                (set! _columnIndex (JR.i32 (+ _columnIndex 1))) (jloop)))))
        (jreturn _geographicMapCellPositionList))))
    (define/public (jm_getCellPositionsAt_3 _layer _currentCellPositionArray _cellPositionArray)
    (let ([_hasChanged JR.null][_size JR.null][_size2 JR.null][_xPortion JR.null][_yPortion JR.null][_x JR.null][_y JR.null][_index2 JR.null][_index JR.null])
      (let/ec jreturn
        (set! _hasChanged #f)
        (set! _size (JR.length _cellPositionArray))
        (set! _size2 (JR.length (vector-ref _cellPositionArray 0)))
        (set! _xPortion (JR.idiv (JR.send _layer jm_getXP_0) (JR.i32 (- _size 1))))
        (set! _yPortion (JR.idiv (JR.send _layer jm_getYP_0) (JR.i32 (- _size 1))))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (begin
                (set! _index2 0)
                (let/ec jbreak (let jloop () (when (< _index2 _size2)
                    (let/ec jcontinue
                (set! _x (JR.i32 (* _xPortion _index)))
                (set! _y (JR.i32 (* _yPortion _index)))
                (vector-set! (vector-ref _cellPositionArray _index) _index2 (JR.send this jm_getCellPositionAtXY_2 _x _y))
                (when (not (eq? (vector-ref (vector-ref _currentCellPositionArray _index) _index2) (vector-ref (vector-ref _cellPositionArray _index) _index2)))
                    (begin
                    (set! _hasChanged #t))))
                    (set! _index2 (JR.i32 (+ _index2 1))) (jloop))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _hasChanged))))
    (define/public (jm_getCellTypeAtXY_2 _x _y)
    (let ([_cellPosition JR.null])
      (let/ec jreturn
        (set! _cellPosition (JR.send this jm_getCellPositionAtXY_2 _x _y))
        (jreturn (JR.send this jm_getCellTypeAt_1 _cellPosition)))))
    (define/public (jm_getGeographicMapCellPositionFactory_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_geographicMapCellPositionFactory this)))))
    (define/public (jm_getGeographicMapCellPositionFactoryInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_geographicMapCellPositionFactoryInterface this)))))
    (define/public (jm_getGeographicMapCellTypeFactory_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_geographicMapCellTypeFactory this)))))
    (define/override (jm_getId_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getId_0)))))
    (define/override (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getName_0)))))
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
        (super jm_reset_0))))
    (define/override (jm_getAllBinaryTiledLayer_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getAllBinaryTiledLayer_0)))))
    (define/override (jm_getCellTypeFromMapCellTypeInt_1 _cellTypeId)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getCellTypeFromMapCellTypeInt_1 _cellTypeId)))))
    (define/override (jm_getCellTypeAt_1 _cellPosition)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getCellTypeAt_1 _cellPosition)))))
    (define/override (jm_getForegroundBasicColor_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getForegroundBasicColor_0)))))
    (define/override (jm_getBackgroundBasicColor_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getBackgroundBasicColor_0)))))))
(define (BasicGeographicMap.jclassValue) BasicGeographicMap%)
(JR.registerType "BasicGeographicMap" BasicGeographicMap%)

(JR.registerClass! BasicGeographicMap% SimpleGeographicMap% #f)

(define BasicGeographicMap.jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY 'jnone)
(define (BasicGeographicMap.jstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY)
  (JR.clinitChain SimpleGeographicMap%)
  (when (eq? BasicGeographicMap.jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY 'jnone) (set! BasicGeographicMap.jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY (JR.newArray JR.null 0)))
  BasicGeographicMap.jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY)
(define (BasicGeographicMap.jsetstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY value)
  (JR.clinitChain SimpleGeographicMap%) (set! BasicGeographicMap.jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY value))

(define (BasicGeographicMap.jinit_9 this _id _name _cellTypeIdToGeographicMapCellType _tiledLayer _foregroundBasicColor _backgroundBasicColor _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory)
  (SimpleGeographicMap.jinit_6 this _id _name _cellTypeIdToGeographicMapCellType _tiledLayer _foregroundBasicColor _backgroundBasicColor)
    (set-field! f_mathUtil this (MathUtil.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_geographicMapCellPositionFactoryInterface this _geographicMapCellPositionFactoryInterface)
        (JR.set-field! f_geographicMapCellPositionFactory this (JR.send _geographicMapCellPositionBaseFactory jm_getInstance_1 this))
        (JR.set-field! f_geographicMapCellTypeFactory this _geographicMapCellTypeFactory))))
(define (BasicGeographicMap.jnew_9 _id _name _cellTypeIdToGeographicMapCellType _tiledLayer _foregroundBasicColor _backgroundBasicColor _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory)
  (JR.clinitChain SimpleGeographicMap%)
  (define this (new BasicGeographicMap% [jclass "BasicGeographicMap"]))
  (BasicGeographicMap.jinit_9 this _id _name _cellTypeIdToGeographicMapCellType _tiledLayer _foregroundBasicColor _backgroundBasicColor _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory)
  this)



