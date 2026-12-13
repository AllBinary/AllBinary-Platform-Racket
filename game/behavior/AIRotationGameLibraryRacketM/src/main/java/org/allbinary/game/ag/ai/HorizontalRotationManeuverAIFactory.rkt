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
;; package org.allbinary.game.ag.ai

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/ai/ArtificialIntelligenceInterfaceFactoryInterface.rkt")
(lazy-require ["./HorizontaRotationManeuverAI.rkt" (HorizontaRotationManeuverAI.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/ai/ArtificialIntelligenceInterfaceFactoryInterface.rkt"))

(define HorizontalRotationManeuverAIFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.ai.HorizontalRotationManeuverAIFactory")
    (define/public (jm_getInstance_3 _hashtable _ownerLayerInterface _gameInput)
    (let ()
      (let/ec jreturn
        (jreturn (HorizontaRotationManeuverAI.jnew_2 _ownerLayerInterface _gameInput)))))))
(define (HorizontalRotationManeuverAIFactory.jclassValue) HorizontalRotationManeuverAIFactory%)
(JR.registerType "HorizontalRotationManeuverAIFactory" HorizontalRotationManeuverAIFactory%)

(define (HorizontalRotationManeuverAIFactory.jinit_0 this)
  (void))
(define (HorizontalRotationManeuverAIFactory.jnew_0)
  (define this (new HorizontalRotationManeuverAIFactory% [jclass "HorizontalRotationManeuverAIFactory"]))
  (HorizontalRotationManeuverAIFactory.jinit_0 this)
  this)



