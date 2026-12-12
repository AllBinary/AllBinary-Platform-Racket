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
  "../../../../../org/allbinary/game/ag/ai/sequence/SequenceAI.rkt"
  "../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../org/allbinary/game/layer/identification/GroupLayerManagerListener.rkt" (GroupLayerManagerListener.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/ag/ai/sequence/SequenceAI.rkt"))

(define NumberOnOwnGroupSequenceAI%
  (class SequenceAI%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.ai.NumberOnOwnGroupSequenceAI")
    (field [f_numberOnSameTeam JR.null])
    (define/override (jm_processAI_1 _allBinaryLayerManager)
    (let ([_layerInterface JR.null][_index JR.null][_size JR.null])
      (let/ec jreturn
        (set! _layerInterface (JR.send this jm_getOwnerLayerInterface_0))
        (set! _index (JR.send this jm_getIndex_0))
        (when (> (JR.length (JR.get-field f_numberOnSameTeam this)) _index)
            (begin
            (set! _size (JR.send (GroupLayerManagerListener.jm_getInstance_0) jm_getGroupSizeFromInterface_1 _layerInterface))
            (when (> (JR.valueCall (vector-ref (JR.get-field f_numberOnSameTeam this) _index) 'jm_intValue_0) _size)
                (begin
                (JR.send this jm_next_0)))))
        (super jm_processAI_1 _allBinaryLayerManager))))))
(define (NumberOnOwnGroupSequenceAI.jclassValue) NumberOnOwnGroupSequenceAI%)
(JR.registerType "NumberOnOwnGroupSequenceAI" NumberOnOwnGroupSequenceAI%)

(JR.registerClass! NumberOnOwnGroupSequenceAI% SequenceAI% #f)

(define (NumberOnOwnGroupSequenceAI.jinit_4 this _numberOnSameTeam _artificialIntelligenceInterface _ownerLayerInterface _gameInput)
  (SequenceAI.jinit_3 this _artificialIntelligenceInterface _ownerLayerInterface _gameInput)
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_numberOnSameTeam this _numberOnSameTeam))))
(define (NumberOnOwnGroupSequenceAI.jnew_4 _numberOnSameTeam _artificialIntelligenceInterface _ownerLayerInterface _gameInput)
  (JR.clinitChain SequenceAI%)
  (define this (new NumberOnOwnGroupSequenceAI% [jclass "NumberOnOwnGroupSequenceAI"]))
  (NumberOnOwnGroupSequenceAI.jinit_4 this _numberOnSameTeam _artificialIntelligenceInterface _ownerLayerInterface _gameInput)
  this)



