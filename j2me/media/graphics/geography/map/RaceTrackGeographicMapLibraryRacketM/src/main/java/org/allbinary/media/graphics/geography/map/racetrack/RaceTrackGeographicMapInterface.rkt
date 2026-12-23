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
  "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapInterface.rkt"))

(define RaceTrackGeographicMapInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapInterface")
    (define/public (jm_getRaceTrackInfo_0)
      (raise (JR.newException "AbstractMethodError" "getRaceTrackInfo")))
    (define/public (jm_setRaceTrackInfo_1 _aRaceTrackInfo)
      (raise (JR.newException "AbstractMethodError" "setRaceTrackInfo")))
    (define/public (jm_getRaceTrackData_0)
      (raise (JR.newException "AbstractMethodError" "getRaceTrackData")))
    (define/public (jm_setRaceTrackData_1 _raceTrackData)
      (raise (JR.newException "AbstractMethodError" "setRaceTrackData")))))
(define (RaceTrackGeographicMapInterface.jclassValue) RaceTrackGeographicMapInterface%)
(JR.registerType "RaceTrackGeographicMapInterface" RaceTrackGeographicMapInterface%)

(define (RaceTrackGeographicMapInterface.jinit_0 this)
  (void))
(define (RaceTrackGeographicMapInterface.jnew_0)
  (define this (new RaceTrackGeographicMapInterface% [jclass "RaceTrackGeographicMapInterface"]))
  (RaceTrackGeographicMapInterface.jinit_0 this)
  this)



