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
(lazy-require ["../../../../../javax/microedition/lcdui/Canvas.rkt" (Canvas.jstatic_KEY_NUM1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/ai/BasicAI.rkt"))

(define SpinnerAI%
  (class BasicAI%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.ai.SpinnerAI")
    (inherit/super jm_processKeyAI_1)
    (field [f_isEven #f])
    (field [f_direction JR.null])
    (define/override (jm_processAI_1 _allBinaryLayerManager)
    (let ()
      (let/ec jreturn
        (if (JR.get-field f_isEven this)
            (begin
            (super jm_processKeyAI_1 (vector-ref (JR.get-field f_direction this) 0))
            (JR.set-field! f_isEven this #f))
            (begin
            (super jm_processKeyAI_1 (Canvas.jstatic_KEY_NUM1))
            (JR.set-field! f_isEven this #t))))))))
(define (SpinnerAI.jclassValue) SpinnerAI%)
(JR.registerType "SpinnerAI" SpinnerAI%)

(JR.registerClass! SpinnerAI% BasicAI% #f)

(define (SpinnerAI.jinit_3 this _direction _ownerLayerInterface _gameInput)
  (BasicAI.jinit_2 this _ownerLayerInterface _gameInput)
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_direction this _direction))))
(define (SpinnerAI.jnew_3 _direction _ownerLayerInterface _gameInput)
  (JR.clinitChain BasicAI%)
  (define this (new SpinnerAI% [jclass "SpinnerAI"]))
  (SpinnerAI.jinit_3 this _direction _ownerLayerInterface _gameInput)
  this)



