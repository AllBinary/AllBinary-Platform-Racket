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
;; package org.allbinary.game.media.graphics.geography.map.racetrack

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTracksPathPrinter.rkt"
  "../../../../../../../../java/lang/System.rkt")
(lazy-require ["../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackRoadsGeographicMapCellHistoryFactory.rkt" (RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathGenerator.rkt" (PathGenerator.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTracksPathPrinter.rkt"))

(define DynamicRaceTracksPathPrinter%
  (class RaceTracksPathPrinter%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.media.graphics.geography.map.racetrack.DynamicRaceTracksPathPrinter")
    (field [f_logUtil JR.null])
    (define/public (jm_printAllPaths_3 _raceTrackGeographicMapInterfaceFactoryInterface _pathFindingInfo _size)
    (let ([_geographicMapInterface JR.null][_list JR.null][_index JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_PROCESS _commonStrings) _e)))])
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _geographicMapInterface (JR.send _raceTrackGeographicMapInterfaceFactoryInterface jm_getTrackInstance_1 (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 _index)))
                (set! _list (JR.send (PathGenerator.jm_getInstance_0) jm_createList_4 _geographicMapInterface (RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0) _pathFindingInfo 10))
                (JR.println (JR.concat "Track " (JR.str _index)))
                (JR.send this jm_printPaths_1 _list))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))))))
(define (DynamicRaceTracksPathPrinter.jclassValue) DynamicRaceTracksPathPrinter%)
(JR.registerType "DynamicRaceTracksPathPrinter" DynamicRaceTracksPathPrinter%)

(JR.registerClass! DynamicRaceTracksPathPrinter% RaceTracksPathPrinter% #f)

(define (DynamicRaceTracksPathPrinter.jinit_0 this)
  (RaceTracksPathPrinter.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
  (void))
(define (DynamicRaceTracksPathPrinter.jnew_0)
  (JR.clinitChain RaceTracksPathPrinter%)
  (define this (new DynamicRaceTracksPathPrinter% [jclass "DynamicRaceTracksPathPrinter"]))
  (DynamicRaceTracksPathPrinter.jinit_0 this)
  this)



