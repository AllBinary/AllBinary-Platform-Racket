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

(define ArtificialIntelligenceFactoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.ai.ArtificialIntelligenceFactoryInterface")
    (define/public (jm_getInstance_1 _anyType)
      (raise (JR.newException "AbstractMethodError" "getInstance")))))
(define (ArtificialIntelligenceFactoryInterface.jclassValue) ArtificialIntelligenceFactoryInterface%)
(JR.registerType "ArtificialIntelligenceFactoryInterface" ArtificialIntelligenceFactoryInterface%)

(define (ArtificialIntelligenceFactoryInterface.jinit_0 this)
  (void))
(define (ArtificialIntelligenceFactoryInterface.jnew_0)
  (define this (new ArtificialIntelligenceFactoryInterface% [jclass "ArtificialIntelligenceFactoryInterface"]))
  (ArtificialIntelligenceFactoryInterface.jinit_0 this)
  this)



