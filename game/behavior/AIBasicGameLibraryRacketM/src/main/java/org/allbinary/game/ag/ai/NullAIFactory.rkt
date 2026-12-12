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
(lazy-require ["./NullAI.rkt" (NullAI.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/ai/ArtificialIntelligenceInterfaceFactoryInterface.rkt"))

(define NullAIFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.ai.NullAIFactory")
    (define/public (jm_getInstance_3 _hashtable _ownerLayerInterface _gameInput)
    (let ()
      (let/ec jreturn
        (jreturn (NullAIFactory.jstatic_NULL_AI)))))))
(define (NullAIFactory.jclassValue) NullAIFactory%)
(JR.registerType "NullAIFactory" NullAIFactory%)

(define NullAIFactory.jcell_NULL_AI 'jnone)
(define (NullAIFactory.jstatic_NULL_AI)
  (when (eq? NullAIFactory.jcell_NULL_AI 'jnone) (set! NullAIFactory.jcell_NULL_AI (NullAI.jnew_0)))
  NullAIFactory.jcell_NULL_AI)
(define (NullAIFactory.jsetstatic_NULL_AI value) (set! NullAIFactory.jcell_NULL_AI value))

(define (NullAIFactory.jinit_0 this)
  (void))
(define (NullAIFactory.jnew_0)
  (define this (new NullAIFactory% [jclass "NullAIFactory"]))
  (NullAIFactory.jinit_0 this)
  this)

(define (NullAIFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (NullAIFactory.jstatic_NULL_AI)))))



