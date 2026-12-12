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
  "../../../../../org/allbinary/ai/ArtificialIntelligence.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/ai/ArtificialIntelligence.rkt"))

(define NullAI%
  (class ArtificialIntelligence%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.ai.NullAI")
    (define/override (jm_processAI_1 _allBinaryLayerManager)
    (let ()
      (let/ec jreturn (void))))))
(define (NullAI.jclassValue) NullAI%)
(JR.registerType "NullAI" NullAI%)

(JR.registerClass! NullAI% ArtificialIntelligence% #f)

(define (NullAI.jinit_0 this)
  (ArtificialIntelligence.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (NullAI.jnew_0)
  (JR.clinitChain ArtificialIntelligence%)
  (define this (new NullAI% [jclass "NullAI"]))
  (NullAI.jinit_0 this)
  this)



