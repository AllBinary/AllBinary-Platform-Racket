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
  "../../../../../org/allbinary/game/ag/ai/tactical/LurchAI.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/ag/ai/tactical/LurchAI.rkt"))

(define LurchRotationAI%
  (class LurchAI%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.ai.LurchRotationAI")
    (field [f_rotationAnimationInterface JR.null])
    (define/override (jm_reverse_0)
    (let ()
      (let/ec jreturn
        (super jm_reverse_0)
        (JR.send this jm_update_0))))
    (define/public (jm_update_0)
    (let ([_rotationAnimationInterface JR.null][_angleIncrementInfo JR.null][_rotationAnimationInterfaceCompositeInterface JR.null])
      (let/ec jreturn
        (if (eq? (JR.get-field f_currentRelativeAngle this) 0)
            (begin
            (set! _rotationAnimationInterface (JR.get-field f_rotationAnimationInterface this))
            (set! _angleIncrementInfo (JR.send (JR.send _rotationAnimationInterface jm_getAngleInfoP_0) jm_getAngleIncrementInfo_0))
            (set! _rotationAnimationInterfaceCompositeInterface (JR.send this jm_getOwnerLayerInterface_0))
            (JR.send _rotationAnimationInterfaceCompositeInterface jm_setFrame_1 (JR.valueCall (JR.get-field f_RIGHT_FRAME _angleIncrementInfo) 'jm_intValue_0)))
            (when (eq? (JR.get-field f_currentRelativeAngle this) 180)
            (begin
            (set! _rotationAnimationInterface (JR.get-field f_rotationAnimationInterface this))
            (set! _angleIncrementInfo (JR.send (JR.send _rotationAnimationInterface jm_getAngleInfoP_0) jm_getAngleIncrementInfo_0))
            (set! _rotationAnimationInterfaceCompositeInterface (JR.send this jm_getOwnerLayerInterface_0))
            (JR.send _rotationAnimationInterfaceCompositeInterface jm_setFrame_1 (JR.valueCall (JR.get-field f_LEFT_FRAME _angleIncrementInfo) 'jm_intValue_0))))))))))
(define (LurchRotationAI.jclassValue) LurchRotationAI%)
(JR.registerType "LurchRotationAI" LurchRotationAI%)

(JR.registerClass! LurchRotationAI% LurchAI% #f)

(define (LurchRotationAI.jinit_2 this _ownerLayerInterface _gameInput)
  (LurchAI.jinit_2 this _ownerLayerInterface _gameInput)
    
    (let ([_rotationAnimationInterfaceCompositeInterface JR.null])
      (let/ec jreturn
        (void)
        (set! _rotationAnimationInterfaceCompositeInterface (JR.send this jm_getOwnerLayerInterface_0))
        (JR.set-field! f_rotationAnimationInterface this (JR.send _rotationAnimationInterfaceCompositeInterface jm_getRotationAnimationInterface_0))
        (JR.send this jm_update_0))))
(define (LurchRotationAI.jnew_2 _ownerLayerInterface _gameInput)
  (JR.clinitChain LurchAI%)
  (define this (new LurchRotationAI% [jclass "LurchRotationAI"]))
  (LurchRotationAI.jinit_2 this _ownerLayerInterface _gameInput)
  this)



