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
(provide (all-defined-out))

(define FinalPositionRaceTrackFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.FinalPositionRaceTrackFactory")))
(define (FinalPositionRaceTrackFactory.jclassValue) FinalPositionRaceTrackFactory%)
(JR.registerType "FinalPositionRaceTrackFactory" FinalPositionRaceTrackFactory%)

(define FinalPositionRaceTrackFactory.jcell_FIRST_POSITION 'jnone)
(define (FinalPositionRaceTrackFactory.jstatic_FIRST_POSITION)
  (when (eq? FinalPositionRaceTrackFactory.jcell_FIRST_POSITION 'jnone) (set! FinalPositionRaceTrackFactory.jcell_FIRST_POSITION 1))
  FinalPositionRaceTrackFactory.jcell_FIRST_POSITION)
(define (FinalPositionRaceTrackFactory.jsetstatic_FIRST_POSITION value) (set! FinalPositionRaceTrackFactory.jcell_FIRST_POSITION value))

(define FinalPositionRaceTrackFactory.jcell_index 'jnone)
(define (FinalPositionRaceTrackFactory.jstatic_index)
  (when (eq? FinalPositionRaceTrackFactory.jcell_index 'jnone) (set! FinalPositionRaceTrackFactory.jcell_index (FinalPositionRaceTrackFactory.jstatic_FIRST_POSITION)))
  FinalPositionRaceTrackFactory.jcell_index)
(define (FinalPositionRaceTrackFactory.jsetstatic_index value) (set! FinalPositionRaceTrackFactory.jcell_index value))

(define (FinalPositionRaceTrackFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (FinalPositionRaceTrackFactory.jnew_0)
  (define this (new FinalPositionRaceTrackFactory% [jclass "FinalPositionRaceTrackFactory"]))
  (FinalPositionRaceTrackFactory.jinit_0 this)
  this)

(define (FinalPositionRaceTrackFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (let ([jvalue (FinalPositionRaceTrackFactory.jstatic_index)]) (set! FinalPositionRaceTrackFactory.jcell_index (JR.i32 (+ (FinalPositionRaceTrackFactory.jstatic_index) 1))) jvalue)))))

(define (FinalPositionRaceTrackFactory.jm_reset_0)
    (let ()
      (let/ec jreturn
        (set! FinalPositionRaceTrackFactory.jcell_index (FinalPositionRaceTrackFactory.jstatic_FIRST_POSITION)))))



