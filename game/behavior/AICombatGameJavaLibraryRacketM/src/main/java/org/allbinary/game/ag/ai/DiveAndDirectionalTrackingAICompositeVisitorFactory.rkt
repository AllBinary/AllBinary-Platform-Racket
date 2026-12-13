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
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/logic/util/visitor/Visitor.rkt" (Visitor.jm_getInstance_0)])
(provide (all-defined-out))

(define DiveAndDirectionalTrackingAICompositeVisitorFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAICompositeVisitorFactory")
    (define/public (jm_getInstance_1 _diveBombAI)
    (let ()
      (let/ec jreturn
        (jreturn (Visitor.jm_getInstance_0)))))))
(define (DiveAndDirectionalTrackingAICompositeVisitorFactory.jclassValue) DiveAndDirectionalTrackingAICompositeVisitorFactory%)
(JR.registerType "DiveAndDirectionalTrackingAICompositeVisitorFactory" DiveAndDirectionalTrackingAICompositeVisitorFactory%)

(define (DiveAndDirectionalTrackingAICompositeVisitorFactory.jinit_0 this)
  (void))
(define (DiveAndDirectionalTrackingAICompositeVisitorFactory.jnew_0)
  (define this (new DiveAndDirectionalTrackingAICompositeVisitorFactory% [jclass "DiveAndDirectionalTrackingAICompositeVisitorFactory"]))
  (DiveAndDirectionalTrackingAICompositeVisitorFactory.jinit_0 this)
  this)



