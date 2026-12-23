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

(define RaceTrackInfo%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo")
    (field [f_id JR.null])
    (field [f_name JR.null])
    (field [f_raceTrackFrictionProperties JR.null])
    (field [f_foregroundBasicColor JR.null])
    (field [f_backgroundBasicColor JR.null])
    (field [f_qualifyTime 0])
    (field [f_worstContinuePosition 0])
    (field [f_totalLaps 0])
    (define/public (jm_getId_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_id this)))))
    (define/public (jm_setId_1 _id)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_id this _id))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_setName_1 _name)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name))))
    (define/public (jm_getQualifyTime_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_qualifyTime this)))))
    (define/public (jm_setQualifyTime_1 _qualifyTime)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_qualifyTime this _qualifyTime))))
    (define/public (jm_getWorstContinuePosition_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_worstContinuePosition this)))))
    (define/public (jm_setWorstContinuePosition_1 _worstContinuePosition)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_worstContinuePosition this _worstContinuePosition))))
    (define/public (jm_getTotalLaps_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_totalLaps this)))))
    (define/public (jm_setTotalLaps_1 _totalLaps)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_totalLaps this _totalLaps))))
    (define/public (jm_getForegroundBasicColor_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_foregroundBasicColor this)))))
    (define/public (jm_setForegroundBasicColor_1 _foregroundBasicColor)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_foregroundBasicColor this _foregroundBasicColor))))
    (define/public (jm_getBackgroundBasicColor_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_backgroundBasicColor this)))))
    (define/public (jm_setBackgroundBasicColor_1 _backgroundBasicColor)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_backgroundBasicColor this _backgroundBasicColor))))
    (define/public (jm_getRaceTrackFrictionProperties_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_raceTrackFrictionProperties this)))))
    (define/public (jm_setRaceTrackFrictionProperties_1 _raceTrackFrictionProperties)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_raceTrackFrictionProperties this _raceTrackFrictionProperties))))))
(define (RaceTrackInfo.jclassValue) RaceTrackInfo%)
(JR.registerType "RaceTrackInfo" RaceTrackInfo%)

(define (RaceTrackInfo.jinit_8 this _id _name _raceTrackFrictionProperties _foregroundBasicColor _backgroundBasicColor _qualifyTime _worstContinuePosition _totalLaps)
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_id this _id)
        (JR.set-field! f_name this _name)
        (JR.set-field! f_raceTrackFrictionProperties this _raceTrackFrictionProperties)
        (JR.set-field! f_backgroundBasicColor this _backgroundBasicColor)
        (JR.set-field! f_foregroundBasicColor this _foregroundBasicColor)
        (JR.set-field! f_qualifyTime this _qualifyTime)
        (JR.set-field! f_worstContinuePosition this _worstContinuePosition)
        (JR.set-field! f_totalLaps this _totalLaps))))
(define (RaceTrackInfo.jnew_8 _id _name _raceTrackFrictionProperties _foregroundBasicColor _backgroundBasicColor _qualifyTime _worstContinuePosition _totalLaps)
  (define this (new RaceTrackInfo% [jclass "RaceTrackInfo"]))
  (RaceTrackInfo.jinit_8 this _id _name _raceTrackFrictionProperties _foregroundBasicColor _backgroundBasicColor _qualifyTime _worstContinuePosition _totalLaps)
  this)



