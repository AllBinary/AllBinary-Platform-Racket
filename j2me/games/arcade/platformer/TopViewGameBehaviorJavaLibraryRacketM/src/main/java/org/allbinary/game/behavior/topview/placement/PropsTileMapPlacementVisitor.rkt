#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary.game.behavior.topview.placement

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "./TileMapPlacementVisitor.rkt")
(lazy-require ["../../../../../../org/allbinary/game/rand/MyRandomFactory.rkt" (MyRandomFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./TileMapPlacementVisitor.rkt"))

(define PropsTileMapPlacementVisitor%
  (class TileMapPlacementVisitor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.behavior.topview.placement.PropsTileMapPlacementVisitor")
    (field [f_logUtil JR.null])
    (field [f_randomFactory JR.null])
    (define/override (jm_visit_2 _lastMap _mapData)
    (let ([_layerIndex JR.null][_tileLayer JR.null][_mapArray JR.null][_size JR.null][_size2 JR.null][_randomInt JR.null][_index2 JR.null][_index JR.null])
      (let/ec jreturn
        (set! _layerIndex 0)
        (set! _tileLayer (JR.send _lastMap jm_getLayer_1 _layerIndex))
        (set! _mapArray (JR.send _tileLayer jm_getMapArray_0))
        (set! _size (JR.length _mapData))
        (set! _size2 (JR.length (vector-ref _mapData 0)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (begin
                (set! _index2 0)
                (let/ec jbreak (let jloop () (when (< _index2 _size2)
                    (let/ec jcontinue
                (if (eq? (vector-ref (vector-ref _mapArray _index) _index2) 14)
                    (begin
                    (void))
                    (begin
                    (JR.send this jm_visit2_4 _mapArray _mapData _index _index2)))
                (when (= (remainder _index 7) 0)
                    (begin
                    (if (eq? (vector-ref (vector-ref _mapArray _index) _index2) 19)
                        (begin
                        (set! _randomInt (JR.send (JR.get-field f_randomFactory this) jm_getAbsoluteNextIntAllowZero_1 3))
                        (if (= _randomInt 0)
                            (begin
                            (vector-set! (vector-ref _mapData _index) _index2 1))
                            (if (= _randomInt 1)
                            (begin
                            (vector-set! (vector-ref _mapData _index) _index2 81))
                            (when (= _randomInt 2)
                            (begin
                            (vector-set! (vector-ref _mapData _index) _index2 97))))))
                        (when (eq? (vector-ref (vector-ref _mapArray _index) _index2) 17)
                        (begin
                        (set! _randomInt (JR.send (JR.get-field f_randomFactory this) jm_getAbsoluteNextIntAllowZero_1 3))
                        (if (= _randomInt 0)
                            (begin
                            (vector-set! (vector-ref _mapData _index) _index2 17))
                            (if (= _randomInt 1)
                            (begin
                            (vector-set! (vector-ref _mapData _index) _index2 81))
                            (when (= _randomInt 2)
                            (begin
                            (vector-set! (vector-ref _mapData _index) _index2 97))))))))))
                (when (= (remainder _index2 7) 0)
                    (begin
                    (when (eq? (vector-ref (vector-ref _mapArray _index) _index2) 34)
                        (begin
                        (set! _randomInt (JR.send (JR.get-field f_randomFactory this) jm_getAbsoluteNextIntAllowZero_1 4))
                        (if (= _randomInt 0)
                            (begin
                            (vector-set! (vector-ref _mapData _index) _index2 33))
                            (if (= _randomInt 1)
                            (begin
                            (vector-set! (vector-ref _mapData _index) _index2 65))
                            (if (= _randomInt 2)
                            (begin
                            (vector-set! (vector-ref _mapData _index) _index2 81))
                            (when (= _randomInt 3)
                            (begin
                            (vector-set! (vector-ref _mapData _index) _index2 97)))))))))))
                    (set! _index2 (JR.i32 (+ _index2 1))) (jloop))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_visit2_4 _mapArray _mapData _index _index2)
    (let ([_commonStrings JR.null][_countX JR.null][_countY JR.null][_index3 JR.null][_index6 JR.null][_index5 JR.null][_x JR.null][_y JR.null][_index4 JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (set! _countX 0)
        (set! _countY 0)
        (set! _index3 (JR.i32 (- _index 1)))
        (begin
            (set! _index4 (JR.i32 (- _index2 1)))
            (let/ec jbreak (let jloop () (when (> _index4 0)
                (let/ec jcontinue
            (set! _index3 (JR.i32 (- _index3 1)))
            (when (or (< _index3 0) (< _index4 0))
                (begin
                (jreturn (void))))
            (when (or (not (eq? (vector-ref (vector-ref _mapArray _index3) _index4) 14)) (not (eq? (vector-ref (vector-ref _mapData _index3) _index4) 0)))
                (begin
                (when (and (> _countX 10) (> _countY 10))
                    (begin
                    (begin
                        (set! _index5 (JR.i32 (+ _index3 1)))
                        (let/ec jbreak (let jloop () (when (< _index5 (JR.i32 (- _index 1)))
                            (let/ec jcontinue
                        (begin
                            (set! _index6 (JR.i32 (+ _index4 1)))
                            (let/ec jbreak (let jloop () (when (< _index6 (JR.i32 (- _index2 1)))
                                (let/ec jcontinue
                            (when (or (not (eq? (vector-ref (vector-ref _mapArray _index5) _index6) 14)) (not (eq? (vector-ref (vector-ref _mapData _index5) _index6) 0)))
                                (begin
                                (jreturn (void)))))
                                (set! _index6 (JR.i32 (+ _index6 1))) (jloop))))))
                            (set! _index5 (JR.i32 (+ _index5 1))) (jloop)))))
                    (set! _x (JR.i32 (- _index (JR.idiv _countX 2))))
                    (set! _y (JR.i32 (- _index2 (JR.idiv _countY 2))))
                    (when (and (and (and (>= _x 0) (>= _y 0)) (< _x (JR.length _mapData))) (< _y (JR.length (vector-ref _mapData 0))))
                        (begin
                        (void)))))
                (jreturn (void))))
            (set! _countY (JR.i32 (+ _countY 1)))
            (set! _countX (JR.i32 (+ _countX 1))))
                (set! _index4 (JR.i32 (- _index4 1))) (jloop))))))))))
(define (PropsTileMapPlacementVisitor.jclassValue) PropsTileMapPlacementVisitor%)
(JR.registerType "PropsTileMapPlacementVisitor" PropsTileMapPlacementVisitor%)

(JR.registerClass! PropsTileMapPlacementVisitor% TileMapPlacementVisitor% #f)

(define (PropsTileMapPlacementVisitor.jinit_0 this)
  (TileMapPlacementVisitor.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_randomFactory this (MyRandomFactory.jm_getInstance_0))
  (void))
(define (PropsTileMapPlacementVisitor.jnew_0)
  (JR.clinitChain TileMapPlacementVisitor%)
  (define this (new PropsTileMapPlacementVisitor% [jclass "PropsTileMapPlacementVisitor"]))
  (PropsTileMapPlacementVisitor.jinit_0 this)
  this)



