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
  "../../../../../org/allbinary/game/ai/BasicAI.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/ai/BasicAI.rkt"))

(define ArrayAI%
  (class BasicAI%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.ai.ArrayAI")
    (field [f_artificialIntelligenceInterfaceArray JR.null])
    (define/override (jm_processAI_1 _allBinaryLayerManager)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.length (JR.get-field f_artificialIntelligenceInterfaceArray this)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send (vector-ref (JR.get-field f_artificialIntelligenceInterfaceArray this) _index) jm_processAI_1 _allBinaryLayerManager))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_getArtificialIntelligenceInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_artificialIntelligenceInterfaceArray this)))))))
(define (ArrayAI.jclassValue) ArrayAI%)
(JR.registerType "ArrayAI" ArrayAI%)

(JR.registerClass! ArrayAI% BasicAI% #f)

(define (ArrayAI.jinit_3 this _artificialIntelligenceInterface _ownerLayerInterface _gameInput)
  (BasicAI.jinit_2 this _ownerLayerInterface _gameInput)
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_artificialIntelligenceInterfaceArray this _artificialIntelligenceInterface))))
(define (ArrayAI.jnew_3 _artificialIntelligenceInterface _ownerLayerInterface _gameInput)
  (JR.clinitChain BasicAI%)
  (define this (new ArrayAI% [jclass "ArrayAI"]))
  (ArrayAI.jinit_3 this _artificialIntelligenceInterface _ownerLayerInterface _gameInput)
  this)



