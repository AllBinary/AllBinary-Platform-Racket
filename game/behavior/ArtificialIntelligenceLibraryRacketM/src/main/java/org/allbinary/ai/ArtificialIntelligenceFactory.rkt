#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
  "./ArtificialIntelligenceFactoryInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./ArtificialIntelligenceFactoryInterface.rkt"))

(define ArtificialIntelligenceFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.ai.ArtificialIntelligenceFactory")
    (define/public (jm_getInstance_1 _anyType)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (ArtificialIntelligenceFactory.jclassValue) ArtificialIntelligenceFactory%)
(JR.registerType "ArtificialIntelligenceFactory" ArtificialIntelligenceFactory%)

(define (ArtificialIntelligenceFactory.jinit_0 this)
  (void))
(define (ArtificialIntelligenceFactory.jnew_0)
  (define this (new ArtificialIntelligenceFactory% [jclass "ArtificialIntelligenceFactory"]))
  (ArtificialIntelligenceFactory.jinit_0 this)
  this)



