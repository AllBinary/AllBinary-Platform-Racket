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
(lazy-require ["../../../../../org/allbinary/game/configuration/feature/InputFeatureFactory.rkt" (InputFeatureFactory.jm_getInstance_0)])
(lazy-require ["./MultiKeyPressesAI.rkt" (MultiKeyPressesAI.jnew_3)])
(lazy-require ["./KeyPressesAI.rkt" (KeyPressesAI.jnew_3)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/ai/ArtificialIntelligenceInterfaceFactoryInterface.rkt"))

(define KeyPressesAIFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.ai.KeyPressesAIFactory")
    (define/public (jm_getInstance_3 _hashtable _ownerLayerInterface _gameInput)
    (let ([_isSingleKeyProcessing JR.null])
      (let/ec jreturn
        (set! _isSingleKeyProcessing (JR.send (InputFeatureFactory.jm_getInstance_0) jm_isSingleKeyProcessing_0))
        (if _isSingleKeyProcessing
            (begin
            (jreturn (KeyPressesAI.jnew_3 _hashtable _ownerLayerInterface _gameInput)))
            (begin
            (jreturn (MultiKeyPressesAI.jnew_3 _hashtable _ownerLayerInterface _gameInput)))))))))
(define (KeyPressesAIFactory.jclassValue) KeyPressesAIFactory%)
(JR.registerType "KeyPressesAIFactory" KeyPressesAIFactory%)

(define (KeyPressesAIFactory.jinit_0 this)
  (void))
(define (KeyPressesAIFactory.jnew_0)
  (define this (new KeyPressesAIFactory% [jclass "KeyPressesAIFactory"]))
  (KeyPressesAIFactory.jinit_0 this)
  this)



