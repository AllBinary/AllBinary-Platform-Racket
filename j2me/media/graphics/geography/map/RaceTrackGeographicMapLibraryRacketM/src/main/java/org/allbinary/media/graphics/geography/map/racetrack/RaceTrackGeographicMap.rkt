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
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap")
    (field [f_customMapGenerator JR.null])
    (define/public (jm_getCustomMapGenerator_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_customMapGenerator this)))))
    (define/public (jm_isValid_1 _geographicMapCellPosition)
    (let ([_customMapArray JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _customMapArray (JR.send (JR.get-field f_customMapGenerator this) jm_getCustomMapArray_0))
        (if (>= (JR.send _geographicMapCellPosition jm_getColumn_0) (JR.length (vector-ref _customMapArray 0)))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "Column: ")
            (JR.send _stringBuffer jm_appendint_1 (JR.send _geographicMapCellPosition jm_getColumn_0))
            (JR.send _stringBuffer jm_append_1 " not in: ")
            (JR.send _stringBuffer jm_appendint_1 (JR.length (vector-ref _customMapArray 0)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))
            (if (= (JR.send _geographicMapCellPosition jm_getColumn_0) (JR.length (vector-ref _customMapArray 0)))
                (begin
                (jreturn #t))
                (begin
                (jreturn #f))))
            (when (> (JR.send _geographicMapCellPosition jm_getRow_0) (JR.length _customMapArray))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "Row: ")
            (JR.send _stringBuffer jm_appendint_1 (JR.send _geographicMapCellPosition jm_getRow_0))
            (JR.send _stringBuffer jm_append_1 " not in: ")
            (JR.send _stringBuffer jm_appendint_1 (JR.length _customMapArray))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))
            (if (= (JR.send _geographicMapCellPosition jm_getRow_0) (JR.length _customMapArray))
                (begin
                (jreturn #t))
                (begin
                (jreturn #f))))))
        (jreturn #t))))))
(define (RaceTrackGeographicMap.jclassValue) RaceTrackGeographicMap%)
(JR.registerType "RaceTrackGeographicMap" RaceTrackGeographicMap%)

(JR.registerClass! RaceTrackGeographicMap% BaseRaceTrackGeographicMap% #f)

(define (RaceTrackGeographicMap.jinit_7 this _raceTrackInfo _raceTrackData _tiledLayerFactoryInterface _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory _customMapGeneratorBaseFactory)
  (BaseRaceTrackGeographicMap.jinit_7 this _raceTrackInfo _raceTrackData (JR.send _tiledLayerFactoryInterface jm_getInstance_2 _raceTrackInfo _raceTrackData) (JR.send (BasicGeographicMapFactory.jnew_0) jm_getInstance_5 _raceTrackInfo _raceTrackData _tiledLayerFactoryInterface _geographicMapCellPositionFactoryInterface _geographicMapCellTypeFactory) _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory)
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_customMapGenerator this (JR.send _customMapGeneratorBaseFactory jm_create_1 this)))))
(define (RaceTrackGeographicMap.jnew_7 _raceTrackInfo _raceTrackData _tiledLayerFactoryInterface _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory _customMapGeneratorBaseFactory)
  (JR.clinitChain BaseRaceTrackGeographicMap%)
  (define this (new RaceTrackGeographicMap% [jclass "RaceTrackGeographicMap"]))
  (RaceTrackGeographicMap.jinit_7 this _raceTrackInfo _raceTrackData _tiledLayerFactoryInterface _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory _customMapGeneratorBaseFactory)
  this)



