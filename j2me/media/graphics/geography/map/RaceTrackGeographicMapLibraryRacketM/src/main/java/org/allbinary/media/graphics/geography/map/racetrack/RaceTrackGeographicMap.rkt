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
;; package org.allbinary.media.graphics.geography.map.racetrack

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "./BaseRaceTrackGeographicMap.rkt")
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["./BasicGeographicMapFactory.rkt" (BasicGeographicMapFactory.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./BaseRaceTrackGeographicMap.rkt"))

(define RaceTrackGeographicMap%
  (class BaseRaceTrackGeographicMap%
    (super-new)
    (field [f_customMapGenerator JR.null])
    (define/public (jm_getCustomMapGenerator_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_customMapGenerator this)))))
    (define/public (jm_isValid_1 _geographicMapCellPosition)
    (let ([_customMapArray JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _customMapArray (send (get-field f_customMapGenerator this) jm_getCustomMapArray_0))
        (if (>= (send _geographicMapCellPosition jm_getColumn_0) (JR.length (vector-ref _customMapArray 0)))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (send _stringBuffer jm_append_1 "Column: ")
            (send _stringBuffer jm_appendint_1 (send _geographicMapCellPosition jm_getColumn_0))
            (send _stringBuffer jm_append_1 " not in: ")
            (send _stringBuffer jm_appendint_1 (JR.length (vector-ref _customMapArray 0)))
            (JR.className (get-field f_logUtil this))
            (if (= (send _geographicMapCellPosition jm_getColumn_0) (JR.length (vector-ref _customMapArray 0)))
                (begin
                (jreturn #t))
                (begin
                (jreturn #f))))
            (when (> (send _geographicMapCellPosition jm_getRow_0) (JR.length _customMapArray))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (send _stringBuffer jm_append_1 "Row: ")
            (send _stringBuffer jm_appendint_1 (send _geographicMapCellPosition jm_getRow_0))
            (send _stringBuffer jm_append_1 " not in: ")
            (send _stringBuffer jm_appendint_1 (JR.length _customMapArray))
            (JR.className (get-field f_logUtil this))
            (if (= (send _geographicMapCellPosition jm_getRow_0) (JR.length _customMapArray))
                (begin
                (jreturn #t))
                (begin
                (jreturn #f))))))
        (jreturn #t))))))
(define (RaceTrackGeographicMap.jclassValue) RaceTrackGeographicMap%)

(JR.registerClass! RaceTrackGeographicMap% BaseRaceTrackGeographicMap% #f)

(define (RaceTrackGeographicMap.jinit_7 this _raceTrackInfo _raceTrackData _tiledLayerFactoryInterface _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory _customMapGeneratorBaseFactory)
  (BaseRaceTrackGeographicMap.jinit_7 this _raceTrackInfo _raceTrackData (send _tiledLayerFactoryInterface jm_getInstance_2 _raceTrackInfo _raceTrackData) (send (BasicGeographicMapFactory.jnew_0) jm_getInstance_5 _raceTrackInfo _raceTrackData _tiledLayerFactoryInterface _geographicMapCellPositionFactoryInterface _geographicMapCellTypeFactory) _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory)
    
    (let ()
      (let/ec jreturn
        (void)
        (set-field! f_customMapGenerator this (send _customMapGeneratorBaseFactory jm_create_1 this)))))
(define (RaceTrackGeographicMap.jnew_7 _raceTrackInfo _raceTrackData _tiledLayerFactoryInterface _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory _customMapGeneratorBaseFactory)
  (JR.clinitChain BaseRaceTrackGeographicMap%)
  (define this (new RaceTrackGeographicMap% [jclass "RaceTrackGeographicMap"]))
  (RaceTrackGeographicMap.jinit_7 this _raceTrackInfo _raceTrackData _tiledLayerFactoryInterface _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory _customMapGeneratorBaseFactory)
  this)



