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
  "../../../../../../../java/lang/Integer.rkt")
(provide (all-defined-out))

(define RaceTrackGeographicMapInterfaceFactoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapInterfaceFactoryInterface")
    (define/public (jm_getLevelInstance_1 _id)
      (raise (JR.newException "AbstractMethodError" "getLevelInstance")))
    (define/public (jm_getTrackInstance_1 _id)
      (raise (JR.newException "AbstractMethodError" "getTrackInstance")))))
(define (RaceTrackGeographicMapInterfaceFactoryInterface.jclassValue) RaceTrackGeographicMapInterfaceFactoryInterface%)
(JR.registerType "RaceTrackGeographicMapInterfaceFactoryInterface" RaceTrackGeographicMapInterfaceFactoryInterface%)

(define (RaceTrackGeographicMapInterfaceFactoryInterface.jinit_0 this)
  (void))
(define (RaceTrackGeographicMapInterfaceFactoryInterface.jnew_0)
  (define this (new RaceTrackGeographicMapInterfaceFactoryInterface% [jclass "RaceTrackGeographicMapInterfaceFactoryInterface"]))
  (RaceTrackGeographicMapInterfaceFactoryInterface.jinit_0 this)
  this)



