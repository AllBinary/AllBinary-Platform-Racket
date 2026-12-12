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
  "../../../../../org/allbinary/ai/ArtificialIntelligenceTransitionInterface.rkt"
  "../../../../../org/allbinary/game/ai/BasicAI.rkt"
  "../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../javax/microedition/lcdui/Canvas.rkt" (Canvas.jstatic_UP Canvas.jstatic_KEY_POUND Canvas.jstatic_KEY_NUM0)])
(lazy-require ["../../../../../org/allbinary/ai/ArtificialIntelligence.rkt" (ArtificialIntelligence.jstatic_AI_ID)])
(lazy-require ["../../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton.rkt" (DisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/util/CircularIndexUtil.rkt" (CircularIndexUtil.jm_createInstanceAt_2)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/ai/BasicAI.rkt"))
(provide (all-from-out "../../../../../org/allbinary/ai/ArtificialIntelligenceTransitionInterface.rkt"))

(define HorizontaRotationManeuverAI%
  (class BasicAI%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.ai.HorizontaRotationManeuverAI")
    (inherit/super jm_processKeyAI_1)
    (field [f_circularIndexUtil JR.null])
    (field [f_currentSpeedDivisor 0])
    (field [f_rotationAnimationInterface JR.null])
    (field [f_baseVelocityInterface JR.null])
    (field [f_velocityInterface JR.null])
    (define/public (jm_transition_0)
    (let ([_rotationAnimationInterface JR.null][_angleIncrementInfo JR.null][_rotationAnimationInterfaceCompositeInterface JR.null][_allbinaryLayer JR.null])
      (let/ec jreturn
        (set! _rotationAnimationInterface (JR.get-field f_rotationAnimationInterface this))
        (set! _angleIncrementInfo (JR.send (JR.send _rotationAnimationInterface jm_getAngleInfoP_0) jm_getAngleIncrementInfo_0))
        (set! _rotationAnimationInterfaceCompositeInterface (JR.send this jm_getOwnerLayerInterface_0))
        (JR.send _rotationAnimationInterfaceCompositeInterface jm_setFrame_1 (JR.valueCall (JR.get-field f_RIGHT_FRAME _angleIncrementInfo) 'jm_intValue_0))
        (set! _allbinaryLayer (JR.send this jm_getOwnerLayerInterface_0))
        (JR.send _allbinaryLayer jm_setPosition_3 (JR.send _allbinaryLayer jm_getXP_0) 1 (JR.send _allbinaryLayer jm_getZP_0)))))
    (define/override (jm_processAI_1 _allBinaryLayerManager)
    (let ([_rotationAnimationInterface JR.null][_angleIncrementInfo JR.null][_frame JR.null][_ownerLayerInterface JR.null][_displayInfo JR.null][_index JR.null])
      (let/ec jreturn
        (set! _rotationAnimationInterface (JR.get-field f_rotationAnimationInterface this))
        (set! _angleIncrementInfo (JR.send (JR.send _rotationAnimationInterface jm_getAngleInfoP_0) jm_getAngleIncrementInfo_0))
        (set! _frame (JR.send (JR.get-field f_rotationAnimationInterface this) jm_getFrame_0))
        (set! _ownerLayerInterface (JR.send this jm_getOwnerLayerInterface_0))
        (when (and (<= (JR.i32 (- (JR.send _ownerLayerInterface jm_getXP_0) (JR.send _ownerLayerInterface jm_getWidth_0))) 0) (= _frame (JR.valueCall (JR.get-field f_LEFT_FRAME _angleIncrementInfo) 'jm_intValue_0)))
            (begin
            (JR.send this jm_reverse_0)
            (JR.send this jm_drop_0)))
        (set! _displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (when (and (> (JR.i32 (+ (JR.send _ownerLayerInterface jm_getX2_0) (JR.send _ownerLayerInterface jm_getWidth_0))) (JR.send _displayInfo jm_getLastWidth_0)) (= _frame (JR.valueCall (JR.get-field f_RIGHT_FRAME _angleIncrementInfo) 'jm_intValue_0)))
            (begin
            (JR.send this jm_reverse_0)
            (JR.send this jm_accelerate_0)
            (JR.send this jm_drop_0)))
        (set! _index (JR.send (JR.get-field f_circularIndexUtil this) jm_getIndex_0))
        (when (and (= (remainder _index (JR.get-field f_currentSpeedDivisor this)) 0) (= (remainder _index 2) 0))
            (begin
            (super jm_processKeyAI_1 (Canvas.jstatic_UP))
            (JR.send (JR.get-field f_velocityInterface this) jm_limitMaxXYVelocity_1 (JR.idiv (JR.send (JR.get-field f_velocityInterface this) jm_getMaxForwardVelocity_0) (JR.get-field f_currentSpeedDivisor this)))))
        (JR.send (JR.get-field f_circularIndexUtil this) jm_next_0)
        (if (= _frame (JR.valueCall (JR.get-field f_LEFT_FRAME _angleIncrementInfo) 'jm_intValue_0))
            (begin
            (super jm_processKeyAI_1 (Canvas.jstatic_KEY_NUM0)))
            (when (= _frame (JR.valueCall (JR.get-field f_RIGHT_FRAME _angleIncrementInfo) 'jm_intValue_0))
            (begin
            (super jm_processKeyAI_1 (Canvas.jstatic_KEY_POUND))))))))
    (define/public (jm_reverse_0)
    (let ([_rotationAnimationInterface JR.null][_angleIncrementInfo JR.null][_frame JR.null][_rotationAnimationInterfaceCompositeInterface JR.null])
      (let/ec jreturn
        (set! _rotationAnimationInterface (JR.get-field f_rotationAnimationInterface this))
        (set! _angleIncrementInfo (JR.send (JR.send _rotationAnimationInterface jm_getAngleInfoP_0) jm_getAngleIncrementInfo_0))
        (set! _frame (JR.send (JR.get-field f_rotationAnimationInterface this) jm_getFrame_0))
        (if (= _frame (JR.valueCall (JR.get-field f_LEFT_FRAME _angleIncrementInfo) 'jm_intValue_0))
            (begin
            (set! _rotationAnimationInterfaceCompositeInterface (JR.send this jm_getOwnerLayerInterface_0))
            (JR.send _rotationAnimationInterfaceCompositeInterface jm_setFrame_1 (JR.valueCall (JR.get-field f_RIGHT_FRAME _angleIncrementInfo) 'jm_intValue_0))
            (JR.send (JR.get-field f_baseVelocityInterface this) jm_zero_0))
            (when (= _frame (JR.valueCall (JR.get-field f_RIGHT_FRAME _angleIncrementInfo) 'jm_intValue_0))
            (begin
            (set! _rotationAnimationInterfaceCompositeInterface (JR.send this jm_getOwnerLayerInterface_0))
            (JR.send _rotationAnimationInterfaceCompositeInterface jm_setFrame_1 (JR.valueCall (JR.get-field f_LEFT_FRAME _angleIncrementInfo) 'jm_intValue_0))
            (JR.send (JR.get-field f_baseVelocityInterface this) jm_zero_0)))))))
    (define/public (jm_accelerate_0)
    (let ()
      (let/ec jreturn
        (when (> (JR.get-field f_currentSpeedDivisor this) 1)
            (begin
            (JR.set-field! f_currentSpeedDivisor this (JR.i32 (- (JR.get-field f_currentSpeedDivisor this) 1))))))))
    (define/public (jm_drop_0)
    (let ([_displayInfo JR.null][_ownerLayerInterface JR.null][_y JR.null])
      (let/ec jreturn
        (set! _displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (set! _ownerLayerInterface (JR.send this jm_getOwnerLayerInterface_0))
        (set! _y (JR.send _ownerLayerInterface jm_getYP_0))
        (if (> (JR.i32 (+ (JR.send _ownerLayerInterface jm_getY2_0) (JR.send _ownerLayerInterface jm_getHeight_0))) (JR.send _displayInfo jm_getLastHeight_0))
            (begin
            (set! _y 0))
            (begin
            (set! _y (JR.i32 (+ _y (JR.i32 (+ (JR.send _ownerLayerInterface jm_getHeight_0) 1)))))))
        (JR.send _ownerLayerInterface jm_setPosition_3 (JR.send _ownerLayerInterface jm_getXP_0) _y (JR.send _ownerLayerInterface jm_getZP_0)))))
    (define/override (jm_getId_0)
    (let ()
      (let/ec jreturn
        (jreturn (ArtificialIntelligence.jstatic_AI_ID)))))))
(define (HorizontaRotationManeuverAI.jclassValue) HorizontaRotationManeuverAI%)
(JR.registerType "HorizontaRotationManeuverAI" HorizontaRotationManeuverAI%)

(JR.registerClass! HorizontaRotationManeuverAI% BasicAI% #f)

(define (HorizontaRotationManeuverAI.jinit_2 this _ownerLayerInterface _gameInput)
  (BasicAI.jinit_2 this _ownerLayerInterface _gameInput)
    (JR.set-field! f_circularIndexUtil this (CircularIndexUtil.jm_createInstanceAt_2 10 (Integer.jstatic_MAX_VALUE)))
    (JR.set-field! f_currentSpeedDivisor this 5)
    
    
    
    (let ([_rotationAnimationInterfaceCompositeInterface JR.null][_velocityInterfaceCompositeInterface JR.null][_rotationAnimationInterface JR.null][_angleIncrementInfo JR.null])
      (let/ec jreturn
        (void)
        (set! _rotationAnimationInterfaceCompositeInterface (JR.send this jm_getOwnerLayerInterface_0))
        (JR.set-field! f_rotationAnimationInterface this (JR.send _rotationAnimationInterfaceCompositeInterface jm_getRotationAnimationInterface_0))
        (set! _velocityInterfaceCompositeInterface (JR.send this jm_getOwnerLayerInterface_0))
        (JR.set-field! f_baseVelocityInterface this (JR.send _velocityInterfaceCompositeInterface jm_getVelocityProperties_0))
        (JR.set-field! f_velocityInterface this (JR.get-field f_baseVelocityInterface this))
        (set! _rotationAnimationInterface (JR.get-field f_rotationAnimationInterface this))
        (set! _angleIncrementInfo (JR.send (JR.send _rotationAnimationInterface jm_getAngleInfoP_0) jm_getAngleIncrementInfo_0))
        (JR.send _rotationAnimationInterfaceCompositeInterface jm_setFrame_1 (JR.valueCall (JR.get-field f_RIGHT_FRAME _angleIncrementInfo) 'jm_intValue_0)))))
(define (HorizontaRotationManeuverAI.jnew_2 _ownerLayerInterface _gameInput)
  (JR.clinitChain BasicAI%)
  (define this (new HorizontaRotationManeuverAI% [jclass "HorizontaRotationManeuverAI"]))
  (HorizontaRotationManeuverAI.jinit_2 this _ownerLayerInterface _gameInput)
  this)



