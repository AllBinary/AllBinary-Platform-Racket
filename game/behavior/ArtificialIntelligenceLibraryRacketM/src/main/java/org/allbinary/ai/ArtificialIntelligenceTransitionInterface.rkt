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
;; package org.allbinary.ai

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ArtificialIntelligenceTransitionInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.ai.ArtificialIntelligenceTransitionInterface")
    (define/public (jm_transition_0)
      (raise (JR.newException "AbstractMethodError" "transition")))))
(define (ArtificialIntelligenceTransitionInterface.jclassValue) ArtificialIntelligenceTransitionInterface%)
(JR.registerType "ArtificialIntelligenceTransitionInterface" ArtificialIntelligenceTransitionInterface%)

(define (ArtificialIntelligenceTransitionInterface.jinit_0 this)
  (void))
(define (ArtificialIntelligenceTransitionInterface.jnew_0)
  (define this (new ArtificialIntelligenceTransitionInterface% [jclass "ArtificialIntelligenceTransitionInterface"]))
  (ArtificialIntelligenceTransitionInterface.jinit_0 this)
  this)



