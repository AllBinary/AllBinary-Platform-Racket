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
  "../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../org/allbinary/game/physics/friction/FrictionData.rkt" (FrictionData.jm_getFrictionDenominator_0)])
(provide (all-defined-out))

(define RaceTrackFrictionProperties%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackFrictionProperties")
    (field [f_ROAD_FRICTION_NOMINATOR 0])
    (field [f_GROUND_FRICTION_NOMINATOR 0])
    (define/public (jm_getRoadFrictionNominator_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_ROAD_FRICTION_NOMINATOR this)))))
    (define/public (jm_getGroundFrictionNominator_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_GROUND_FRICTION_NOMINATOR this)))))))
(define (RaceTrackFrictionProperties.jclassValue) RaceTrackFrictionProperties%)
(JR.registerType "RaceTrackFrictionProperties" RaceTrackFrictionProperties%)

(define (RaceTrackFrictionProperties.jinit_2 this _roadFriction _groundFriction)
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_ROAD_FRICTION_NOMINATOR this (JR.i32 (- (FrictionData.jm_getFrictionDenominator_0) _roadFriction)))
        (JR.set-field! f_GROUND_FRICTION_NOMINATOR this (JR.i32 (- (FrictionData.jm_getFrictionDenominator_0) _groundFriction))))))
(define (RaceTrackFrictionProperties.jnew_2 _roadFriction _groundFriction)
  (define this (new RaceTrackFrictionProperties% [jclass "RaceTrackFrictionProperties"]))
  (RaceTrackFrictionProperties.jinit_2 this _roadFriction _groundFriction)
  this)



