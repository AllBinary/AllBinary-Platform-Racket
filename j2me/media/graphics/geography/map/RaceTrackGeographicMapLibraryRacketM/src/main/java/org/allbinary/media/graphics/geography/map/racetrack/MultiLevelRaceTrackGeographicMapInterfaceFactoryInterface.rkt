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
  "./RaceTrackGeographicMapInterfaceFactoryInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./RaceTrackGeographicMapInterfaceFactoryInterface.rkt"))

(define MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface")
    (define/public (jm_getFirstWaveWithTrack_1 _track)
      (raise (JR.newException "AbstractMethodError" "getFirstWaveWithTrack")))
    (define/public (jm_getTotalTracks_0)
      (raise (JR.newException "AbstractMethodError" "getTotalTracks")))
    (define/public (jm_getTotalLevels_0)
      (raise (JR.newException "AbstractMethodError" "getTotalLevels")))))
(define (MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface.jclassValue) MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface%)
(JR.registerType "MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface" MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface%)

(define (MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface.jinit_0 this)
  (void))
(define (MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface.jnew_0)
  (define this (new MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface% [jclass "MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface"]))
  (MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface.jinit_0 this)
  this)



