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
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(provide (all-defined-out))

(define BasicGeographicMapCellPositionFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory")
    (field [f_logUtil JR.null])
    (field [f_geographicMapCellPositionArray JR.null])
    (field [f_geographicMapInterface JR.null])
    (field [f_geographicMapCellPositionFactoryInterface JR.null])
    (field [f_columns 0])
    (field [f_rows 0])
    (field [f_tiledLayer JR.null])
    (define/public (jm_init_0)
    (let ([_tiledLayer JR.null][_columns JR.null][_rows JR.null][_width JR.null][_height JR.null][_row JR.null][_column JR.null])
      (let/ec jreturn
        (set! _tiledLayer (JR.get-field f_tiledLayer this))
        (set! _columns (JR.send this jm_getColumns_0))
        (set! _rows (JR.send this jm_getRows_0))
        (set! _width (JR.send _tiledLayer jm_getCellWidth_0))
        (set! _height (JR.send _tiledLayer jm_getCellHeight_0))
        (begin
            (set! _column 0)
            (let/ec jbreak (let jloop () (when (< _column _columns)
                (let/ec jcontinue
            (begin
                (set! _row 0)
                (let/ec jbreak (let jloop () (when (< _row _rows)
                    (let/ec jcontinue
                (JR.send this jm_createInstance_4 _column _row _width _height))
                    (set! _row (JR.i32 (+ _row 1))) (jloop))))))
                (set! _column (JR.i32 (+ _column 1))) (jloop))))))))
    (define/public (jm_visit_1 _geographicMapCelPositionFactoryInitVisitorInterface)
    (let ([_tiledLayer JR.null][_columns JR.null][_rows JR.null][_cellPosition JR.null][_row JR.null][_column JR.null][_commonSeps JR.null])
      (let/ec jreturn
        (set! _tiledLayer (JR.get-field f_tiledLayer this))
        (set! _columns (JR.send this jm_getColumns_0))
        (set! _rows (JR.send this jm_getRows_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonSeps (CommonSeps.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_BRACKET_OPEN _commonSeps)) jm_appendint_1 _rows) jm_append_1 (JR.get-field f_BRACKET_CLOSE _commonSeps)) jm_append_1 (JR.get-field f_BRACKET_OPEN _commonSeps)) jm_appendint_1 _columns) jm_append_1 (JR.get-field f_BRACKET_CLOSE _commonSeps)) jm_toString_0) this "visit" _e)
            (raise _e)))])
            (set! _cellPosition JR.null)
            (begin
                (set! _column 0)
                (let/ec jbreak (let jloop () (when (< _column _columns)
                    (let/ec jcontinue
                (begin
                    (set! _row 0)
                    (let/ec jbreak (let jloop () (when (< _row _rows)
                        (let/ec jcontinue
                    (set! _cellPosition (JR.send this jm_getAt_2 _column _row))
                    (JR.send _geographicMapCelPositionFactoryInitVisitorInterface jm_visit_2 _tiledLayer _cellPosition))
                        (set! _row (JR.i32 (+ _row 1))) (jloop))))))
                    (set! _column (JR.i32 (+ _column 1))) (jloop)))))))))
    (define/public (jm_getAt_2 _i_column _i_row)
    (let ()
      (let/ec jreturn
        (jreturn (vector-ref (vector-ref (JR.get-field f_geographicMapCellPositionArray this) _i_row) _i_column)))))
    (define/public (jm_getInstance_1 _anotherMapGeographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getAt_2 (JR.send _anotherMapGeographicMapCellPosition jm_getColumn_0) (JR.send _anotherMapGeographicMapCellPosition jm_getRow_0))))))
    (define/public (jm_createInstance_4 _i_column _i_row _width _height)
    (let ([_cellPositionCanBeNull JR.null])
      (let/ec jreturn
        (set! _cellPositionCanBeNull (vector-ref (vector-ref (JR.get-field f_geographicMapCellPositionArray this) _i_row) _i_column))
        (when (JR.null? _cellPositionCanBeNull)
            (begin
            (set! _cellPositionCanBeNull (JR.send (JR.get-field f_geographicMapCellPositionFactoryInterface this) jm_getInstance_7 (JR.get-field f_geographicMapInterface this) _i_column _i_row (JR.get-field f_columns this) (JR.get-field f_rows this) _width _height))
            (vector-set! (vector-ref (JR.get-field f_geographicMapCellPositionArray this) _i_row) _i_column _cellPositionCanBeNull)))
        (jreturn _cellPositionCanBeNull))))
    (define/public (jm_getColumns_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_columns this)))))
    (define/public (jm_getRows_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_rows this)))))))
(define (BasicGeographicMapCellPositionFactory.jclassValue) BasicGeographicMapCellPositionFactory%)
(JR.registerType "BasicGeographicMapCellPositionFactory" BasicGeographicMapCellPositionFactory%)

(define (BasicGeographicMapCellPositionFactory.jinit_1 this _geographicMapInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_geographicMapInterface this _geographicMapInterface)
        (JR.set-field! f_geographicMapCellPositionFactoryInterface this (JR.send (JR.get-field f_geographicMapInterface this) jm_getGeographicMapCellPositionFactoryInterface_0))
        (JR.set-field! f_tiledLayer this (JR.send (JR.get-field f_geographicMapInterface this) jm_getAllBinaryTiledLayer_0))
        (JR.set-field! f_columns this (JR.send (JR.get-field f_tiledLayer this) jm_getColumns_0))
        (JR.set-field! f_rows this (JR.send (JR.get-field f_tiledLayer this) jm_getRows_0))
        (JR.set-field! f_geographicMapCellPositionArray this (JR.newArray JR.null (JR.get-field f_rows this) (JR.get-field f_columns this)))
        (JR.send this jm_init_0))))
(define (BasicGeographicMapCellPositionFactory.jnew_1 _geographicMapInterface)
  (define this (new BasicGeographicMapCellPositionFactory% [jclass "BasicGeographicMapCellPositionFactory"]))
  (BasicGeographicMapCellPositionFactory.jinit_1 this _geographicMapInterface)
  this)



