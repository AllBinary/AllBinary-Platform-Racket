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

(define UpDownVectorAI%
  (class BasicAI%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.ai.UpDownVectorAI")
    (field [f_velocityInterface JR.null])
    (field [f_index 0])
    (define/override (jm_processAI_1 _allBinaryLayerManager)
    (let ([_y JR.null][_basicDecimal JR.null])
      (let/ec jreturn
        (set! _y (JR.i32 (* (JR.send (JR.send this jm_getOwnerLayerInterface_0) jm_getHeight_0) 270)))
        (if (< (JR.get-field f_index this) 5)
            (begin
            (set! _basicDecimal (JR.send (JR.get-field f_velocityInterface this) jm_getVelocityYBasicDecimalP_0))
            (JR.send _basicDecimal jm_setint_1 0)
            (JR.send _basicDecimal jm_addint_1 _y)
            (JR.set-field! f_index this (JR.i32 (+ (JR.get-field f_index this) 1))))
            (if (< (JR.get-field f_index this) 10)
            (begin
            (set! _basicDecimal (JR.send (JR.get-field f_velocityInterface this) jm_getVelocityYBasicDecimalP_0))
            (JR.send _basicDecimal jm_setint_1 0)
            (JR.send _basicDecimal jm_subtractint_1 _y)
            (JR.set-field! f_index this (JR.i32 (+ (JR.get-field f_index this) 1))))
            (begin
            (JR.set-field! f_index this 0)
            (JR.send this jm_processAI_1 _allBinaryLayerManager)))))))))
(define (UpDownVectorAI.jclassValue) UpDownVectorAI%)
(JR.registerType "UpDownVectorAI" UpDownVectorAI%)

(JR.registerClass! UpDownVectorAI% BasicAI% #f)

(define (UpDownVectorAI.jinit_2 this _ownerLayerInterface _gameInput)
  (BasicAI.jinit_2 this _ownerLayerInterface _gameInput)
    
    (JR.set-field! f_index this 0)
    (let ([_velocityInterfaceCompositeInterface JR.null])
      (let/ec jreturn
        (void)
        (set! _velocityInterfaceCompositeInterface (JR.send this jm_getOwnerLayerInterface_0))
        (JR.set-field! f_velocityInterface this (JR.send _velocityInterfaceCompositeInterface jm_getVelocityProperties_0))
        (JR.send (JR.send (JR.get-field f_velocityInterface this) jm_getVelocityYBasicDecimalP_0) jm_setint_1 0))))
(define (UpDownVectorAI.jnew_2 _ownerLayerInterface _gameInput)
  (JR.clinitChain BasicAI%)
  (define this (new UpDownVectorAI% [jclass "UpDownVectorAI"]))
  (UpDownVectorAI.jinit_2 this _ownerLayerInterface _gameInput)
  this)



