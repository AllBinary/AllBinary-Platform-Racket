#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
  "../../../../../../../java/lang/Integer.rkt"
  "./RaceTrackGeographicMapInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./RaceTrackGeographicMapInterface.rkt"))

(define NullRaceTrackGeographicMap%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.NullRaceTrackGeographicMap")
    (define/public (jm_getId_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getAllBinaryTiledLayer_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getCellPositionsAt_3 _layer _currentCellPositionArray _cellPositionArray)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getCellPositionAtXY_2 _x _y)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getCellPositionAtXYNoThrow_2 _x _y)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getCellTypeFromMapCellTypeInt_1 _cellTypeId)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getCellTypeAtXY_2 _x _y)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getCellTypeAt_1 _geographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getGeographicMapCellPositionFactory_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getGeographicMapCellPositionFactoryInterface_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getForegroundBasicColor_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getBackgroundBasicColor_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getRaceTrackInfo_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_setRaceTrackInfo_1 _aRaceTrackInfo)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getRaceTrackData_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_setRaceTrackData_1 _raceTrackData)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (NullRaceTrackGeographicMap.jclassValue) NullRaceTrackGeographicMap%)
(JR.registerType "NullRaceTrackGeographicMap" NullRaceTrackGeographicMap%)

(define NullRaceTrackGeographicMap.jcell_NULL_RACE_TRACK_GEOGRAPHIC_MAP 'jnone)
(define (NullRaceTrackGeographicMap.jstatic_NULL_RACE_TRACK_GEOGRAPHIC_MAP)
  (when (eq? NullRaceTrackGeographicMap.jcell_NULL_RACE_TRACK_GEOGRAPHIC_MAP 'jnone) (set! NullRaceTrackGeographicMap.jcell_NULL_RACE_TRACK_GEOGRAPHIC_MAP (NullRaceTrackGeographicMap.jnew_0)))
  NullRaceTrackGeographicMap.jcell_NULL_RACE_TRACK_GEOGRAPHIC_MAP)
(define (NullRaceTrackGeographicMap.jsetstatic_NULL_RACE_TRACK_GEOGRAPHIC_MAP value) (set! NullRaceTrackGeographicMap.jcell_NULL_RACE_TRACK_GEOGRAPHIC_MAP value))

(define (NullRaceTrackGeographicMap.jinit_0 this)
  (void))
(define (NullRaceTrackGeographicMap.jnew_0)
  (define this (new NullRaceTrackGeographicMap% [jclass "NullRaceTrackGeographicMap"]))
  (NullRaceTrackGeographicMap.jinit_0 this)
  this)



