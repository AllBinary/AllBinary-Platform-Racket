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
  "../../../allbinary_java.rkt"
  "../../../org/allbinary/graphics/IdentifierInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../org/allbinary/graphics/IdentifierInterface.rkt"))

(define ArtificialIntelligenceInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.ai.ArtificialIntelligenceInterface")
    (define/public (jm_processAI_1 _layerManager)
      (raise (JR.newException "AbstractMethodError" "processAI")))))
(define (ArtificialIntelligenceInterface.jclassValue) ArtificialIntelligenceInterface%)
(JR.registerType "ArtificialIntelligenceInterface" ArtificialIntelligenceInterface%)

(define (ArtificialIntelligenceInterface.jinit_0 this)
  (void))
(define (ArtificialIntelligenceInterface.jnew_0)
  (define this (new ArtificialIntelligenceInterface% [jclass "ArtificialIntelligenceInterface"]))
  (ArtificialIntelligenceInterface.jinit_0 this)
  this)



