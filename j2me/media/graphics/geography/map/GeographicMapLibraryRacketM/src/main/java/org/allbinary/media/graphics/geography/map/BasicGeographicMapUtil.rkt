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
(provide (all-defined-out))

(define BasicGeographicMapUtil%
  (class JObject%
    (super-new)
    (field [f_logUtil JR.null])
    (define/public (jm_getBorderingRow_2 _direction _oldGeographicMapCellPosition)
    (let ([_LOCATION_CHANGE JR.null])
      (let/ec jreturn
        (set! _LOCATION_CHANGE 1)
        (let ([jswitch _direction])
            (cond
                [(or (equal? jswitch 0))
                (jreturn (send _oldGeographicMapCellPosition jm_getRow_0))]
                [(or (equal? jswitch 1))
                (jreturn (send _oldGeographicMapCellPosition jm_getRow_0))]
                [(or (equal? jswitch 2))
                (jreturn (JR.i32 (+ (send _oldGeographicMapCellPosition jm_getRow_0) _LOCATION_CHANGE)))]
                [(or (equal? jswitch 3))
                (jreturn (JR.i32 (- (send _oldGeographicMapCellPosition jm_getRow_0) _LOCATION_CHANGE)))]
                [else
                (raise (JR.newException "Exception" "Only Four Directions"))])))))
    (define/public (jm_getBorderingColumn_2 _direction _oldGeographicMapCellPosition)
    (let ([_LOCATION_CHANGE JR.null])
      (let/ec jreturn
        (set! _LOCATION_CHANGE 1)
        (let ([jswitch _direction])
            (cond
                [(or (equal? jswitch 0))
                (jreturn (JR.i32 (- (send _oldGeographicMapCellPosition jm_getColumn_0) _LOCATION_CHANGE)))]
                [(or (equal? jswitch 1))
                (jreturn (JR.i32 (+ (send _oldGeographicMapCellPosition jm_getColumn_0) _LOCATION_CHANGE)))]
                [(or (equal? jswitch 2))
                (jreturn (send _oldGeographicMapCellPosition jm_getColumn_0))]
                [(or (equal? jswitch 3))
                (jreturn (send _oldGeographicMapCellPosition jm_getColumn_0))]
                [else
                (raise (JR.newException "Exception" "Only Four Directions"))])))))
    (define/public (jm_isSameCellPosition_2 _fromGeographicMapCellPosition _toGeographicMapCellPosition)
    (let ([_fromColumn JR.null][_fromRow JR.null][_goColumn JR.null][_goRow JR.null])
      (let/ec jreturn
        (set! _fromColumn (send _fromGeographicMapCellPosition jm_getColumn_0))
        (set! _fromRow (send _fromGeographicMapCellPosition jm_getRow_0))
        (set! _goColumn (send _toGeographicMapCellPosition jm_getColumn_0))
        (set! _goRow (send _toGeographicMapCellPosition jm_getRow_0))
        (if (and (= _fromColumn _goColumn) (= _fromRow _goRow))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_createAllBinaryTiledLayerArray_1 _geographicMapInterfaceArray)
    (let ([_tiledLayerArray JR.null])
      (let/ec jreturn
        (set! _tiledLayerArray (JR.newArray JR.null (JR.length _geographicMapInterfaceArray)))
        (jreturn (send this jm_getAllBinaryTiledLayerArray_3 _geographicMapInterfaceArray _tiledLayerArray 0)))))
    (define/public (jm_getAllBinaryTiledLayerArray_3 _geographicMapInterfaceArray _tiledLayerArray _startIndex)
    (let ([_geographicMapInterface JR.null][_size JR.null][_count JR.null][_index JR.null])
      (let/ec jreturn
        (set! _geographicMapInterface JR.null)
        (set! _size (JR.length _geographicMapInterfaceArray))
        (set! _count 0)
        (begin
            (set! _index (JR.i32 (+ _size _startIndex)))
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) _startIndex)
                (let/ec jcontinue
            (set! _geographicMapInterface (vector-ref _geographicMapInterfaceArray _index))
            (vector-set! _tiledLayerArray (let ([jvalue _count]) (set! _count (JR.i32 (+ _count 1))) jvalue) (send _geographicMapInterface jm_getAllBinaryTiledLayer_0))) (jloop)))))
        (jreturn _tiledLayerArray))))
    (define/public (jm_move_3 _geographicMapInterfaceArray _dx _dy)
    (let ([_geographicMapInterface JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _geographicMapInterface JR.null)
        (set! _size (JR.length _geographicMapInterfaceArray))
        (begin
            (set! _index _size)
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (set! _geographicMapInterface (vector-ref _geographicMapInterfaceArray _index))
            (JR.className (send _geographicMapInterface jm_getAllBinaryTiledLayer_0))) (jloop))))))))
    (define/public (jm_setPosition_3 _geographicMapInterfaceArray _x _y)
    (let ([_geographicMapInterface JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _geographicMapInterface JR.null)
        (set! _size (JR.length _geographicMapInterfaceArray))
        (begin
            (set! _index _size)
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (set! _geographicMapInterface (vector-ref _geographicMapInterfaceArray _index))
            (JR.className (send _geographicMapInterface jm_getAllBinaryTiledLayer_0))) (jloop))))))))))
(define (BasicGeographicMapUtil.jclassValue) BasicGeographicMapUtil%)

(define BasicGeographicMapUtil.jcell_instance 'jnone)
(define (BasicGeographicMapUtil.jstatic_instance)
  (when (eq? BasicGeographicMapUtil.jcell_instance 'jnone) (set! BasicGeographicMapUtil.jcell_instance (BasicGeographicMapUtil.jnew_0)))
  BasicGeographicMapUtil.jcell_instance)
(define (BasicGeographicMapUtil.jsetstatic_instance value) (set! BasicGeographicMapUtil.jcell_instance value))

(define (BasicGeographicMapUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
  (void))
(define (BasicGeographicMapUtil.jnew_0)
  (define this (new BasicGeographicMapUtil% [jclass "BasicGeographicMapUtil"]))
  (BasicGeographicMapUtil.jinit_0 this)
  this)

(define (BasicGeographicMapUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (BasicGeographicMapUtil.jstatic_instance)))))



