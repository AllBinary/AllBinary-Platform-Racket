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
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil")
    (field [f_logUtil JR.null])
    (define/public (jm_getBorderingRow_2 _direction _oldGeographicMapCellPosition)
    (let ([_LOCATION_CHANGE JR.null])
      (let/ec jreturn
        (set! _LOCATION_CHANGE 1)
        (let ([jswitch _direction]) (let/ec jbreak (letrec (
        [jcase1 (lambda () (void)
                (jreturn (JR.send _oldGeographicMapCellPosition jm_getRow_0)) (jcase2))]
        [jcase2 (lambda () (void)
                (jreturn (JR.send _oldGeographicMapCellPosition jm_getRow_0)) (jcase3))]
        [jcase3 (lambda () (void)
                (jreturn (JR.i32 (+ (JR.send _oldGeographicMapCellPosition jm_getRow_0) _LOCATION_CHANGE))) (jcase4))]
        [jcase4 (lambda () (void)
                (jreturn (JR.i32 (- (JR.send _oldGeographicMapCellPosition jm_getRow_0) _LOCATION_CHANGE))) (jcase5))]
        [jcase5 (lambda () (void)
                (raise (JR.newException "Exception" "Only Four Directions")))]) (cond
        [(or (equal? jswitch 0)) (jcase1)]
        [(or (equal? jswitch 1)) (jcase2)]
        [(or (equal? jswitch 2)) (jcase3)]
        [(or (equal? jswitch 3)) (jcase4)] [else (jcase5)])))))))
    (define/public (jm_getBorderingColumn_2 _direction _oldGeographicMapCellPosition)
    (let ([_LOCATION_CHANGE JR.null])
      (let/ec jreturn
        (set! _LOCATION_CHANGE 1)
        (let ([jswitch _direction]) (let/ec jbreak (letrec (
        [jcase1 (lambda () (void)
                (jreturn (JR.i32 (- (JR.send _oldGeographicMapCellPosition jm_getColumn_0) _LOCATION_CHANGE))) (jcase2))]
        [jcase2 (lambda () (void)
                (jreturn (JR.i32 (+ (JR.send _oldGeographicMapCellPosition jm_getColumn_0) _LOCATION_CHANGE))) (jcase3))]
        [jcase3 (lambda () (void)
                (jreturn (JR.send _oldGeographicMapCellPosition jm_getColumn_0)) (jcase4))]
        [jcase4 (lambda () (void)
                (jreturn (JR.send _oldGeographicMapCellPosition jm_getColumn_0)) (jcase5))]
        [jcase5 (lambda () (void)
                (raise (JR.newException "Exception" "Only Four Directions")))]) (cond
        [(or (equal? jswitch 0)) (jcase1)]
        [(or (equal? jswitch 1)) (jcase2)]
        [(or (equal? jswitch 2)) (jcase3)]
        [(or (equal? jswitch 3)) (jcase4)] [else (jcase5)])))))))
    (define/public (jm_isSameCellPosition_2 _fromGeographicMapCellPosition _toGeographicMapCellPosition)
    (let ([_fromColumn JR.null][_fromRow JR.null][_goColumn JR.null][_goRow JR.null])
      (let/ec jreturn
        (set! _fromColumn (JR.send _fromGeographicMapCellPosition jm_getColumn_0))
        (set! _fromRow (JR.send _fromGeographicMapCellPosition jm_getRow_0))
        (set! _goColumn (JR.send _toGeographicMapCellPosition jm_getColumn_0))
        (set! _goRow (JR.send _toGeographicMapCellPosition jm_getRow_0))
        (if (and (= _fromColumn _goColumn) (= _fromRow _goRow))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_createAllBinaryTiledLayerArray_1 _geographicMapInterfaceArray)
    (let ([_tiledLayerArray JR.null])
      (let/ec jreturn
        (set! _tiledLayerArray (JR.newArray JR.null (JR.length _geographicMapInterfaceArray)))
        (jreturn (JR.send this jm_getAllBinaryTiledLayerArray_3 _geographicMapInterfaceArray _tiledLayerArray 0)))))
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
            (vector-set! _tiledLayerArray (let ([jvalue _count]) (set! _count (JR.i32 (+ _count 1))) jvalue) (JR.send _geographicMapInterface jm_getAllBinaryTiledLayer_0))) (jloop)))))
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
            (JR.send (JR.send _geographicMapInterface jm_getAllBinaryTiledLayer_0) jm_moveDXY_2 _dx _dy)) (jloop))))))))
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
            (JR.send (JR.send _geographicMapInterface jm_getAllBinaryTiledLayer_0) jm_setPosition_3 _x _y (JR.send (JR.send _geographicMapInterface jm_getAllBinaryTiledLayer_0) jm_getZP_0))) (jloop))))))))))
(define (BasicGeographicMapUtil.jclassValue) BasicGeographicMapUtil%)
(JR.registerType "BasicGeographicMapUtil" BasicGeographicMapUtil%)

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



