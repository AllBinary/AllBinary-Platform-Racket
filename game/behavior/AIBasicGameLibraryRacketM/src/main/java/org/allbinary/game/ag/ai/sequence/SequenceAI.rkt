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
  "../../../../../../org/allbinary/game/ag/ai/ArrayAI.rkt")
(lazy-require ["../../../../../../org/allbinary/ai/ArtificialIntelligence.rkt" (ArtificialIntelligence.jstatic_AI_ID)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/game/ag/ai/ArrayAI.rkt"))

(define SequenceAI%
  (class ArrayAI%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.ai.sequence.SequenceAI")
    (field [f_index 0])
    (define/override (jm_processAI_1 _allBinaryLayerManager)
    (let ()
      (let/ec jreturn
        (JR.send (vector-ref (JR.send this jm_getArtificialIntelligenceInterface_0) (JR.get-field f_index this)) jm_processAI_1 _allBinaryLayerManager))))
    (define/public (jm_next_0)
    (let ([_artificialIntelligenceInterface JR.null][_artificialIntelligenceTransitionInterface JR.null])
      (let/ec jreturn
        (JR.set-field! f_index this (JR.i32 (+ (JR.get-field f_index this) 1)))
        (set! _artificialIntelligenceInterface (JR.send this jm_getSelectedArtificialIntelligenceInterface_0))
        (when (= (JR.send _artificialIntelligenceInterface jm_getId_0) (ArtificialIntelligence.jstatic_AI_ID))
            (begin
            (set! _artificialIntelligenceTransitionInterface _artificialIntelligenceInterface)
            (JR.send _artificialIntelligenceTransitionInterface jm_transition_0))))))
    (define/public (jm_getIndex_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_index this)))))
    (define/public (jm_setIndex_1 _index)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_index this _index))))
    (define/public (jm_getSelectedArtificialIntelligenceInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (vector-ref (JR.send this jm_getArtificialIntelligenceInterface_0) (JR.get-field f_index this))))))
    (define/override (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (SequenceAI.jstatic_SEQUENCE_AI)))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (super jm_toString_0))
        (JR.send _stringBuffer jm_append_1 " Selected AI: ")
        (JR.send _stringBuffer jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 (JR.send this jm_getSelectedArtificialIntelligenceInterface_0)))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (SequenceAI.jclassValue) SequenceAI%)
(JR.registerType "SequenceAI" SequenceAI%)

(JR.registerClass! SequenceAI% ArrayAI% #f)

(define SequenceAI.jcell_SEQUENCE_AI 'jnone)
(define (SequenceAI.jstatic_SEQUENCE_AI)
  (JR.clinitChain ArrayAI%)
  (when (eq? SequenceAI.jcell_SEQUENCE_AI 'jnone) (set! SequenceAI.jcell_SEQUENCE_AI "Sequence AI"))
  SequenceAI.jcell_SEQUENCE_AI)
(define (SequenceAI.jsetstatic_SEQUENCE_AI value)
  (JR.clinitChain ArrayAI%) (set! SequenceAI.jcell_SEQUENCE_AI value))

(define (SequenceAI.jinit_3 this _artificialIntelligenceInterfaceArray _ownerLayerInterface _gameInput)
  (ArrayAI.jinit_3 this _artificialIntelligenceInterfaceArray _ownerLayerInterface _gameInput)
    
    (let ()
      (let/ec jreturn
        (void))))
(define (SequenceAI.jnew_3 _artificialIntelligenceInterfaceArray _ownerLayerInterface _gameInput)
  (JR.clinitChain ArrayAI%)
  (define this (new SequenceAI% [jclass "SequenceAI"]))
  (SequenceAI.jinit_3 this _artificialIntelligenceInterfaceArray _ownerLayerInterface _gameInput)
  this)



