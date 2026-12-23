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
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/direction/DirectionFactory.rkt" (DirectionFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/CellPosition.rkt" (CellPosition.jm_toStringCellPosition_1)])
(provide (all-defined-out))

(define GeographicMapDirectionUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil")
    (field [f_MESSAGE JR.null])
    (field [f_ERROR JR.null])
    (field [f_EQUAL JR.null])
    (define/public (jm_getDirectionFromCellPositionToAdjacentCellPosition_2 _fromGeographicMapCellPosition _toGeographicMapCellPosition)
    (let ([_fromColumn JR.null][_fromRow JR.null][_goColumn JR.null][_goRow JR.null][_directionFactory JR.null])
      (let/ec jreturn
        (set! _fromColumn (JR.send _fromGeographicMapCellPosition jm_getColumn_0))
        (set! _fromRow (JR.send _fromGeographicMapCellPosition jm_getRow_0))
        (set! _goColumn (JR.send _toGeographicMapCellPosition jm_getColumn_0))
        (set! _goRow (JR.send _toGeographicMapCellPosition jm_getRow_0))
        (set! _directionFactory (DirectionFactory.jm_getInstance_0))
        (if (= (JR.i32 (- _fromColumn 1)) _goColumn)
            (begin
            (jreturn (JR.get-field f_LEFT _directionFactory)))
            (if (= (JR.i32 (+ _fromColumn 1)) _goColumn)
            (begin
            (jreturn (JR.get-field f_RIGHT _directionFactory)))
            (if (= (JR.i32 (- _fromRow 1)) _goRow)
            (begin
            (jreturn (JR.get-field f_UP _directionFactory)))
            (if (= (JR.i32 (+ _fromRow 1)) _goRow)
            (begin
            (jreturn (JR.get-field f_DOWN _directionFactory)))
            (if (eq? _fromGeographicMapCellPosition _toGeographicMapCellPosition)
            (begin
            (jreturn (JR.get-field f_NO_DIRECTION _directionFactory)))
            (when (and (= _fromRow _goRow) (= _fromColumn _goColumn))
            (begin
            (raise (JR.newException "Exception" (JR.get-field f_MESSAGE this))))))))))
        (jreturn (JR.get-field f_NOT_BORDERED_WITH _directionFactory)))))
    (define/public (jm_getEightDirectionFromCellPositionToAdjacentCellPosition_2 _fromGeographicMapCellPosition _toGeographicMapCellPosition)
    (let ([_fromColumn JR.null][_fromRow JR.null][_goColumn JR.null][_goRow JR.null][_directionFactory JR.null])
      (let/ec jreturn
        (set! _fromColumn (JR.send _fromGeographicMapCellPosition jm_getColumn_0))
        (set! _fromRow (JR.send _fromGeographicMapCellPosition jm_getRow_0))
        (set! _goColumn (JR.send _toGeographicMapCellPosition jm_getColumn_0))
        (set! _goRow (JR.send _toGeographicMapCellPosition jm_getRow_0))
        (set! _directionFactory (DirectionFactory.jm_getInstance_0))
        (if (= _fromRow _goRow)
            (begin
            (if (= (JR.i32 (- _fromColumn 1)) _goColumn)
                (begin
                (jreturn (JR.get-field f_LEFT _directionFactory)))
                (when (= (JR.i32 (+ _fromColumn 1)) _goColumn)
                (begin
                (jreturn (JR.get-field f_RIGHT _directionFactory))))))
            (if (= (JR.i32 (- _fromRow 1)) _goRow)
            (begin
            (when (= _fromColumn _goColumn)
                (begin
                (jreturn (JR.get-field f_UP _directionFactory))))
            (if (= (JR.i32 (- _fromColumn 1)) _goColumn)
                (begin
                (jreturn (JR.get-field f_UP_LEFT _directionFactory)))
                (when (= (JR.i32 (+ _fromColumn 1)) _goColumn)
                (begin
                (jreturn (JR.get-field f_UP_RIGHT _directionFactory))))))
            (if (= (JR.i32 (+ _fromRow 1)) _goRow)
            (begin
            (when (= _fromColumn _goColumn)
                (begin
                (jreturn (JR.get-field f_DOWN _directionFactory))))
            (if (= (JR.i32 (- _fromColumn 1)) _goColumn)
                (begin
                (jreturn (JR.get-field f_DOWN_LEFT _directionFactory)))
                (when (= (JR.i32 (+ _fromColumn 1)) _goColumn)
                (begin
                (jreturn (JR.get-field f_DOWN_RIGHT _directionFactory))))))
            (if (eq? _fromGeographicMapCellPosition _toGeographicMapCellPosition)
            (begin
            (jreturn (JR.get-field f_NO_DIRECTION _directionFactory)))
            (when (and (= _fromRow _goRow) (= _fromColumn _goColumn))
            (begin
            (raise (JR.newException "Exception" (JR.get-field f_MESSAGE this)))))))))
        (jreturn (JR.get-field f_NOT_BORDERED_WITH _directionFactory)))))
    (define/public (jm_getDirectionFromCellPositionToCellPosition_2 _fromGeographicMapCellPosition _toGeographicMapCellPosition)
    (let ([_fromColumn JR.null][_fromRow JR.null][_goColumn JR.null][_goRow JR.null][_directionFactory JR.null][_stringMaker JR.null][_string JR.null])
      (let/ec jreturn
        (set! _fromColumn (JR.send _fromGeographicMapCellPosition jm_getColumn_0))
        (set! _fromRow (JR.send _fromGeographicMapCellPosition jm_getRow_0))
        (set! _goColumn (JR.send _toGeographicMapCellPosition jm_getColumn_0))
        (set! _goRow (JR.send _toGeographicMapCellPosition jm_getRow_0))
        (set! _directionFactory (DirectionFactory.jm_getInstance_0))
        (if (> _fromColumn _goColumn)
            (begin
            (jreturn (JR.get-field f_LEFT _directionFactory)))
            (if (< _fromColumn _goColumn)
            (begin
            (jreturn (JR.get-field f_RIGHT _directionFactory)))
            (if (> _fromRow _goRow)
            (begin
            (jreturn (JR.get-field f_UP _directionFactory)))
            (when (< _fromRow _goRow)
            (begin
            (jreturn (JR.get-field f_DOWN _directionFactory)))))))
        (set! _stringMaker (StringMaker.jnew_0))
        (set! _string (JR.send (JR.send (JR.send (JR.send _stringMaker jm_append_1 (CellPosition.jm_toStringCellPosition_1 _fromGeographicMapCellPosition)) jm_append_1 " == ") jm_append_1 (CellPosition.jm_toStringCellPosition_1 _toGeographicMapCellPosition)) jm_toString_0))
        (JR.send _stringMaker jm_delete_2 0 (JR.valueCall _stringMaker 'jm_length_0))
        (raise (JR.newException "Exception" (JR.send (JR.send (JR.send _stringMaker jm_append_1 "Error: ") jm_append_1 _string) jm_toString_0))))))
    (define/public (jm_getEightDirectionFromCellPositionToCellPosition_2 _fromGeographicMapCellPosition _toGeographicMapCellPosition)
    (let ([_fromColumn JR.null][_fromRow JR.null][_goColumn JR.null][_goRow JR.null][_directionFactory JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _fromColumn (JR.send _fromGeographicMapCellPosition jm_getColumn_0))
        (set! _fromRow (JR.send _fromGeographicMapCellPosition jm_getRow_0))
        (set! _goColumn (JR.send _toGeographicMapCellPosition jm_getColumn_0))
        (set! _goRow (JR.send _toGeographicMapCellPosition jm_getRow_0))
        (set! _directionFactory (DirectionFactory.jm_getInstance_0))
        (if (eq? _fromGeographicMapCellPosition _toGeographicMapCellPosition)
            (begin
            (jreturn (JR.get-field f_NO_DIRECTION _directionFactory)))
            (if (= _fromRow _goRow)
            (begin
            (if (> _fromColumn _goColumn)
                (begin
                (jreturn (JR.get-field f_LEFT _directionFactory)))
                (when (< _fromColumn _goColumn)
                (begin
                (jreturn (JR.get-field f_RIGHT _directionFactory))))))
            (if (> _fromRow _goRow)
            (begin
            (if (> _fromColumn _goColumn)
                (begin
                (jreturn (JR.get-field f_UP_LEFT _directionFactory)))
                (if (< _fromColumn _goColumn)
                (begin
                (jreturn (JR.get-field f_UP_RIGHT _directionFactory)))
                (when (= _fromColumn _goColumn)
                (begin
                (jreturn (JR.get-field f_UP _directionFactory)))))))
            (when (< _fromRow _goRow)
            (begin
            (if (> _fromColumn _goColumn)
                (begin
                (jreturn (JR.get-field f_DOWN_LEFT _directionFactory)))
                (if (< _fromColumn _goColumn)
                (begin
                (jreturn (JR.get-field f_DOWN_RIGHT _directionFactory)))
                (when (= _fromColumn _goColumn)
                (begin
                (jreturn (JR.get-field f_DOWN _directionFactory)))))))))))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_ERROR this))
        (JR.send _stringBuffer jm_append_1 (CellPosition.jm_toStringCellPosition_1 _fromGeographicMapCellPosition))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_EQUAL this))
        (JR.send _stringBuffer jm_append_1 (CellPosition.jm_toStringCellPosition_1 _toGeographicMapCellPosition))
        (raise (JR.newException "Exception" (JR.send _stringBuffer jm_toString_0))))))))
(define (GeographicMapDirectionUtil.jclassValue) GeographicMapDirectionUtil%)
(JR.registerType "GeographicMapDirectionUtil" GeographicMapDirectionUtil%)

(define GeographicMapDirectionUtil.jcell_instance 'jnone)
(define (GeographicMapDirectionUtil.jstatic_instance)
  (when (eq? GeographicMapDirectionUtil.jcell_instance 'jnone) (set! GeographicMapDirectionUtil.jcell_instance (GeographicMapDirectionUtil.jnew_0)))
  GeographicMapDirectionUtil.jcell_instance)
(define (GeographicMapDirectionUtil.jsetstatic_instance value) (set! GeographicMapDirectionUtil.jcell_instance value))

(define (GeographicMapDirectionUtil.jinit_0 this)
    (set-field! f_MESSAGE this "Cell Position should have been cached!!!")
    (set-field! f_ERROR this "Error: ")
    (set-field! f_EQUAL this " == ")
    (let ()
      (let/ec jreturn (void))))
(define (GeographicMapDirectionUtil.jnew_0)
  (define this (new GeographicMapDirectionUtil% [jclass "GeographicMapDirectionUtil"]))
  (GeographicMapDirectionUtil.jinit_0 this)
  this)

(define (GeographicMapDirectionUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GeographicMapDirectionUtil.jstatic_instance)))))



