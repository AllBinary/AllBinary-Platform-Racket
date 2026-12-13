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
(lazy-require ["../../../../../javax/microedition/lcdui/Canvas.rkt" (Canvas.jstatic_LEFT)])
(lazy-require ["./SpinnerAI.rkt" (SpinnerAI.jnew_3)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/ai/ArtificialIntelligenceInterfaceFactoryInterface.rkt"))

(define SpinnerAIFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.ai.SpinnerAIFactory")
    (define/public (jm_getInstance_3 _hashtable _ownerLayerInterface _gameInput)
    (let ([_direction JR.null])
      (let/ec jreturn
        (set! _direction (JR.typedArray #\I (vector (Canvas.jstatic_LEFT))))
        (jreturn (SpinnerAI.jnew_3 _direction _ownerLayerInterface _gameInput)))))))
(define (SpinnerAIFactory.jclassValue) SpinnerAIFactory%)
(JR.registerType "SpinnerAIFactory" SpinnerAIFactory%)

(define (SpinnerAIFactory.jinit_0 this)
  (void))
(define (SpinnerAIFactory.jnew_0)
  (define this (new SpinnerAIFactory% [jclass "SpinnerAIFactory"]))
  (SpinnerAIFactory.jinit_0 this)
  this)



