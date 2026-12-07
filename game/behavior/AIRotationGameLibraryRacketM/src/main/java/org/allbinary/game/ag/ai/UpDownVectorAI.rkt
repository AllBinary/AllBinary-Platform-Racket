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
        (set! _y (JR.i32 (* (send (send this jm_getOwnerLayerInterface_0) jm_getHeight_0) 270)))
        (if (< (get-field f_index this) 5)
            (begin
            (set! _basicDecimal (send (get-field f_velocityInterface this) jm_getVelocityYBasicDecimalP_0))
            (send _basicDecimal jm_setint_1 0)
            (send _basicDecimal jm_addint_1 _y)
            (set-field! f_index this (JR.i32 (+ (get-field f_index this) 1))))
            (if (< (get-field f_index this) 10)
            (begin
            (set! _basicDecimal (send (get-field f_velocityInterface this) jm_getVelocityYBasicDecimalP_0))
            (send _basicDecimal jm_setint_1 0)
            (send _basicDecimal jm_subtractint_1 _y)
            (set-field! f_index this (JR.i32 (+ (get-field f_index this) 1))))
            (begin
            (set-field! f_index this 0)
            (send this jm_processAI_1 _allBinaryLayerManager)))))))))
(define (UpDownVectorAI.jclassValue) UpDownVectorAI%)
(JR.registerType "UpDownVectorAI" UpDownVectorAI%)

(JR.registerClass! UpDownVectorAI% BasicAI% #f)

(define (UpDownVectorAI.jinit_2 this _ownerLayerInterface _gameInput)
  (BasicAI.jinit_2 this _ownerLayerInterface _gameInput)
    
    (set-field! f_index this 0)
    (let ([_velocityInterfaceCompositeInterface JR.null])
      (let/ec jreturn
        (void)
        (set! _velocityInterfaceCompositeInterface (send this jm_getOwnerLayerInterface_0))
        (set-field! f_velocityInterface this (send _velocityInterfaceCompositeInterface jm_getVelocityProperties_0))
        (send (send (get-field f_velocityInterface this) jm_getVelocityYBasicDecimalP_0) jm_setint_1 0))))
(define (UpDownVectorAI.jnew_2 _ownerLayerInterface _gameInput)
  (JR.clinitChain BasicAI%)
  (define this (new UpDownVectorAI% [jclass "UpDownVectorAI"]))
  (UpDownVectorAI.jinit_2 this _ownerLayerInterface _gameInput)
  this)



