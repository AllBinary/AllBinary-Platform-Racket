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
;; package org.allbinary.media.graphics.geography.map.racetrack.drop

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../org/allbinary/media/graphics/geography/map/drop/BaseDropCellPositionGenerator.rkt")
(lazy-require ["../../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/util/BasicArrayListUtil.rkt" (BasicArrayListUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.rkt" (GeographicMapCellTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/NullRaceTrackGeographicMap.rkt" (NullRaceTrackGeographicMap.jstatic_NULL_RACE_TRACK_GEOGRAPHIC_MAP)])
(lazy-require ["../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackRoadsGeographicMapCellHistoryFactory.rkt" (RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory.rkt" (GameTickTimeDelayHelperFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/media/graphics/geography/map/drop/BaseDropCellPositionGenerator.rkt"))

(define RaceTrackDropCellPositionGenerator%
  (class BaseDropCellPositionGenerator%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackDropCellPositionGenerator")
    (field [f_list JR.null])
    (field [f_timeDelayHelper JR.null])
    (field [f_STRAIGHTAWAY 0])
    (field [f_raceTrackGeographicMap JR.null])
    (field [f_raceTrackGeographicMapCellTypeFactory JR.null])
    (field [f_basicArrayListUtil JR.null])
    (define/public (jm_init_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_list this) jm_clear_0))))
    (define/override (jm_isDropAllowedAt_1 _geographicMapCellPosition)
    (let ([_raceTrackGeographicMapCellType JR.null][_raceTrackGeographicMapCellTypeFactory JR.null])
      (let/ec jreturn
        (set! _raceTrackGeographicMapCellType (JR.send (JR.get-field f_raceTrackGeographicMap this) jm_getCellTypeAt_1 _geographicMapCellPosition))
        (set! _raceTrackGeographicMapCellTypeFactory (JR.get-field f_raceTrackGeographicMapCellTypeFactory this))
        (when (or (eq? _raceTrackGeographicMapCellType (JR.get-field f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE _raceTrackGeographicMapCellTypeFactory)) (eq? _raceTrackGeographicMapCellType (JR.get-field f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE _raceTrackGeographicMapCellTypeFactory)))
            (begin
            (jreturn #t)))
        (jreturn #f))))
    (define/override (jm_update_2 _allBinaryGameLayerManager _geographicMapInterface)
    (let ([_baseRaceTrackGeographicMap JR.null][_roadGeographicMapCellHistory JR.null][_trackedList JR.null][_geographicMapCellPosition JR.null][_lastIndex JR.null][_total JR.null][_ahead JR.null][_index JR.null][_size JR.null])
      (let/ec jreturn
        (JR.send this jm_init_0)
        (set! _baseRaceTrackGeographicMap _geographicMapInterface)
        (JR.set-field! f_raceTrackGeographicMap this _baseRaceTrackGeographicMap)
        (JR.set-field! f_raceTrackGeographicMapCellTypeFactory this (JR.send _baseRaceTrackGeographicMap jm_getGeographicMapCellTypeFactory_0))
        (set! _roadGeographicMapCellHistory (RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0))
        (set! _trackedList (JR.send _roadGeographicMapCellHistory jm_getTracked_0))
        (set! _geographicMapCellPosition JR.null)
        (set! _lastIndex (JR.i32 (- (JR.send _trackedList jm_size_0) 1)))
        (set! _total 0)
        (set! _ahead 0)
        (begin
            (set! _index _lastIndex)
            (let/ec jbreak (let jloop () (when (> _index 0)
                (let/ec jcontinue
            (set! _geographicMapCellPosition (JR.send _trackedList jm_get_1 _index))
            (set! _total 0)
            (set! _ahead _index)
            (let/ec jbreak (let jloop () (when (JR.send this jm_isDropAllowedAt_1 (JR.send _trackedList jm_get_1 _ahead))
                    (let/ec jcontinue
                (set! _total (JR.i32 (+ _total 1)))
                (when (> _total (JR.get-field f_STRAIGHTAWAY this))
                    (begin
                    (JR.send (JR.get-field f_list this) jm_add_1 _geographicMapCellPosition)
                    (jbreak (void))))
                (set! _ahead (JR.i32 (+ _ahead 1)))
                (when (> _ahead _lastIndex)
                    (begin
                    (jbreak (void))))) (jloop)))))
                (set! _index (JR.i32 (- _index 1))) (jloop)))))
        (set! _size (JR.send (JR.get-field f_list this) jm_size_0))
        (begin
            (set! _index (JR.i32 (- _size 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (JR.send this jm_drop_2 _allBinaryGameLayerManager _index))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))
    (define/override (jm_processTick_1 _allBinaryLayerManager)
    (let ([_index JR.null])
      (let/ec jreturn
        (when (JR.send (JR.get-field f_timeDelayHelper this) jm_isTime_1 (JR.get-field f_startTime (GameTickTimeDelayHelperFactory.jm_getInstance_0)))
            (begin
            (set! _index (JR.send (JR.get-field f_basicArrayListUtil this) jm_getRandomIndex_1 (JR.get-field f_list this)))
            (JR.send this jm_drop_2 _allBinaryLayerManager _index))))))
    (define/public (jm_drop_2 _allBinaryLayerManager _index)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "Exception" (JR.get-field f_NOT_IMPLEMENTED (CommonStrings.jm_getInstance_0)))))))))
(define (RaceTrackDropCellPositionGenerator.jclassValue) RaceTrackDropCellPositionGenerator%)
(JR.registerType "RaceTrackDropCellPositionGenerator" RaceTrackDropCellPositionGenerator%)

(JR.registerClass! RaceTrackDropCellPositionGenerator% BaseDropCellPositionGenerator% #f)

(define (RaceTrackDropCellPositionGenerator.jinit_0 this)
  (BaseDropCellPositionGenerator.jinit_0 this)
    (set-field! f_list this (BasicArrayListD.jnew_0))
    
    (set-field! f_STRAIGHTAWAY this 4)
    (set-field! f_raceTrackGeographicMap this (NullRaceTrackGeographicMap.jstatic_NULL_RACE_TRACK_GEOGRAPHIC_MAP))
    (set-field! f_raceTrackGeographicMapCellTypeFactory this (GeographicMapCellTypeFactory.jm_getInstance_0))
    (set-field! f_basicArrayListUtil this (BasicArrayListUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_timeDelayHelper this (TimeDelayHelper.jnew_1 10000)))))
(define (RaceTrackDropCellPositionGenerator.jnew_0)
  (JR.clinitChain BaseDropCellPositionGenerator%)
  (define this (new RaceTrackDropCellPositionGenerator% [jclass "RaceTrackDropCellPositionGenerator"]))
  (RaceTrackDropCellPositionGenerator.jinit_0 this)
  this)



