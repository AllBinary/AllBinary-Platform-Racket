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
  "../../../../../../../org/allbinary/game/configuration/feature/GameFeature.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/game/configuration/feature/GameFeature.rkt"))

(define RaceTrackGameFeature%
  (class GameFeature%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGameFeature")))
(define (RaceTrackGameFeature.jclassValue) RaceTrackGameFeature%)
(JR.registerType "RaceTrackGameFeature" RaceTrackGameFeature%)

(JR.registerClass! RaceTrackGameFeature% GameFeature% #f)

(define RaceTrackGameFeature.jcell_MINI_MAP 'jnone)
(define (RaceTrackGameFeature.jstatic_MINI_MAP)
  (JR.clinitChain GameFeature%)
  (when (eq? RaceTrackGameFeature.jcell_MINI_MAP 'jnone) (set! RaceTrackGameFeature.jcell_MINI_MAP (RaceTrackGameFeature.jnew_1 "Mini Map")))
  RaceTrackGameFeature.jcell_MINI_MAP)
(define (RaceTrackGameFeature.jsetstatic_MINI_MAP value)
  (JR.clinitChain GameFeature%) (set! RaceTrackGameFeature.jcell_MINI_MAP value))

(define RaceTrackGameFeature.jcell_AUTO_FINISH_AI 'jnone)
(define (RaceTrackGameFeature.jstatic_AUTO_FINISH_AI)
  (JR.clinitChain GameFeature%)
  (when (eq? RaceTrackGameFeature.jcell_AUTO_FINISH_AI 'jnone) (set! RaceTrackGameFeature.jcell_AUTO_FINISH_AI (RaceTrackGameFeature.jnew_1 "Auto Finish AI")))
  RaceTrackGameFeature.jcell_AUTO_FINISH_AI)
(define (RaceTrackGameFeature.jsetstatic_AUTO_FINISH_AI value)
  (JR.clinitChain GameFeature%) (set! RaceTrackGameFeature.jcell_AUTO_FINISH_AI value))

(define (RaceTrackGameFeature.jinit_1 this _name)
  (GameFeature.jinit_1 this _name)
    (let ()
      (let/ec jreturn
        (void))))
(define (RaceTrackGameFeature.jnew_1 _name)
  (JR.clinitChain GameFeature%)
  (define this (new RaceTrackGameFeature% [jclass "RaceTrackGameFeature"]))
  (RaceTrackGameFeature.jinit_1 this _name)
  this)



