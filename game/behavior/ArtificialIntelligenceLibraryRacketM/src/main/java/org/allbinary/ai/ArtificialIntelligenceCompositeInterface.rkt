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

(define ArtificialIntelligenceCompositeInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.ai.ArtificialIntelligenceCompositeInterface")
    (define/public (jm_getArtificialIntelligenceInterface_0)
      (raise (JR.newException "AbstractMethodError" "getArtificialIntelligenceInterface")))))
(define (ArtificialIntelligenceCompositeInterface.jclassValue) ArtificialIntelligenceCompositeInterface%)
(JR.registerType "ArtificialIntelligenceCompositeInterface" ArtificialIntelligenceCompositeInterface%)

(define (ArtificialIntelligenceCompositeInterface.jinit_0 this)
  (void))
(define (ArtificialIntelligenceCompositeInterface.jnew_0)
  (define this (new ArtificialIntelligenceCompositeInterface% [jclass "ArtificialIntelligenceCompositeInterface"]))
  (ArtificialIntelligenceCompositeInterface.jinit_0 this)
  this)



