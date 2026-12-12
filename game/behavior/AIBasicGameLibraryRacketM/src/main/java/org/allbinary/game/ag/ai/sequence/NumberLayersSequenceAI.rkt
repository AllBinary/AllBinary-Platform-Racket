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
;; package org.allbinary.game.ag.ai.sequence

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "./SequenceAI.rkt")
(provide (all-defined-out))
(provide (all-from-out "./SequenceAI.rkt"))

(define NumberLayersSequenceAI%
  (class SequenceAI%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.ai.sequence.NumberLayersSequenceAI")
    (field [f_numberOfLayersLeft 0])
    (define/override (jm_processAI_1 _allBinaryLayerManager)
    (let ()
      (let/ec jreturn
        (when (= (JR.send this jm_getIndex_0) 0)
            (begin
            (when (< (JR.send _allBinaryLayerManager jm_getSize_0) (JR.get-field f_numberOfLayersLeft this))
                (begin
                (JR.send this jm_setIndex_1 1)))))
        (super jm_processAI_1 _allBinaryLayerManager))))))
(define (NumberLayersSequenceAI.jclassValue) NumberLayersSequenceAI%)
(JR.registerType "NumberLayersSequenceAI" NumberLayersSequenceAI%)

(JR.registerClass! NumberLayersSequenceAI% SequenceAI% #f)

(define (NumberLayersSequenceAI.jinit_4 this _numberOfEnemiesLeft _artificialIntelligenceInterface _ownerLayerInterface _gameInput)
  (SequenceAI.jinit_3 this _artificialIntelligenceInterface _ownerLayerInterface _gameInput)
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_numberOfLayersLeft this _numberOfEnemiesLeft))))
(define (NumberLayersSequenceAI.jnew_4 _numberOfEnemiesLeft _artificialIntelligenceInterface _ownerLayerInterface _gameInput)
  (JR.clinitChain SequenceAI%)
  (define this (new NumberLayersSequenceAI% [jclass "NumberLayersSequenceAI"]))
  (NumberLayersSequenceAI.jinit_4 this _numberOfEnemiesLeft _artificialIntelligenceInterface _ownerLayerInterface _gameInput)
  this)



