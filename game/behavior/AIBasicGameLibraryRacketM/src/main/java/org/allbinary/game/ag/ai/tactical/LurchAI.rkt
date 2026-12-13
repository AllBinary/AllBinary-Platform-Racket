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
;; package org.allbinary.game.ag.ai.tactical

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/game/ai/BasicAI.rkt")
(lazy-require ["../../../../../../javax/microedition/lcdui/Canvas.rkt" (Canvas.jstatic_KEY_POUND Canvas.jstatic_KEY_NUM0)])
(lazy-require ["../../../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton.rkt" (DisplayInfoSingleton.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/game/ai/BasicAI.rkt"))

(define LurchAI%
  (class BasicAI%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.ai.tactical.LurchAI")
    (inherit/super jm_processKeyAI_1)
    (field [f_currentRelativeAngle 0])
    (field [f_currentSpeed 0])
    (define/override (jm_processAI_1 _allBinaryLayerManager)
    (let ([_ownerLayerInterface JR.null][_x JR.null])
      (let/ec jreturn
        (if (= (JR.get-field f_currentSpeed this) (JR.i32 (- 1)))
            (begin
            (JR.set-field! f_currentSpeed this 5))
            (begin
            (JR.set-field! f_currentSpeed this (JR.i32 (- 1)))))
        (set! _ownerLayerInterface (JR.send this jm_getOwnerLayerInterface_0))
        (set! _x (JR.send _ownerLayerInterface jm_getXP_0))
        (when (<= (JR.i32 (- (JR.send _ownerLayerInterface jm_getXP_0) (JR.get-field f_currentSpeed this))) 0)
            (begin
            (JR.send this jm_reverse_0)
            (JR.send this jm_drop_0)))
        (when (> (JR.i32 (+ (JR.send _ownerLayerInterface jm_getX2_0) (JR.get-field f_currentSpeed this))) (JR.send (DisplayInfoSingleton.jm_getInstance_0) jm_getLastWidth_0))
            (begin
            (JR.send this jm_reverse_0)
            (JR.send this jm_accelerate_0)
            (JR.send this jm_drop_0)))
        (if (= (JR.get-field f_currentRelativeAngle this) 0)
            (begin
            (set! _x (JR.i32 (+ _x (JR.get-field f_currentSpeed this)))))
            (when (= (JR.get-field f_currentRelativeAngle this) 180)
            (begin
            (set! _x (JR.i32 (- _x (JR.get-field f_currentSpeed this)))))))
        (JR.send _ownerLayerInterface jm_setPosition_3 _x (JR.send _ownerLayerInterface jm_getYP_0) (JR.send _ownerLayerInterface jm_getZP_0))
        (if (= (JR.get-field f_currentRelativeAngle this) 0)
            (begin
            (super jm_processKeyAI_1 (Canvas.jstatic_KEY_NUM0)))
            (when (= (JR.get-field f_currentRelativeAngle this) 180)
            (begin
            (super jm_processKeyAI_1 (Canvas.jstatic_KEY_POUND))))))))
    (define/public (jm_reverse_0)
    (let ()
      (let/ec jreturn
        (if (= (JR.get-field f_currentRelativeAngle this) 180)
            (begin
            (JR.set-field! f_currentRelativeAngle this 0))
            (when (= (JR.get-field f_currentRelativeAngle this) 0)
            (begin
            (JR.set-field! f_currentRelativeAngle this 180)))))))
    (define/public (jm_accelerate_0)
    (let ()
      (let/ec jreturn
        (when (< (JR.get-field f_currentSpeed this) 20)
            (begin
            (JR.set-field! f_currentSpeed this (JR.i32 (+ (JR.get-field f_currentSpeed this) 1))))))))
    (define/public (jm_drop_0)
    (let ([_ownerLayerInterface JR.null][_y JR.null])
      (let/ec jreturn
        (set! _ownerLayerInterface (JR.send this jm_getOwnerLayerInterface_0))
        (set! _y (JR.send _ownerLayerInterface jm_getYP_0))
        (if (> (JR.i32 (+ (JR.send _ownerLayerInterface jm_getY2_0) (JR.send _ownerLayerInterface jm_getHeight_0))) (JR.send (DisplayInfoSingleton.jm_getInstance_0) jm_getLastHeight_0))
            (begin
            (set! _y 0))
            (begin
            (set! _y (JR.i32 (+ _y (JR.i32 (+ (JR.send _ownerLayerInterface jm_getHeight_0) 1)))))))
        (JR.send _ownerLayerInterface jm_setPosition_3 (JR.send _ownerLayerInterface jm_getXP_0) _y (JR.send _ownerLayerInterface jm_getZP_0)))))))
(define (LurchAI.jclassValue) LurchAI%)
(JR.registerType "LurchAI" LurchAI%)

(JR.registerClass! LurchAI% BasicAI% #f)

(define (LurchAI.jinit_2 this _ownerLayerInterface _gameInput)
  (BasicAI.jinit_2 this _ownerLayerInterface _gameInput)
    (set-field! f_currentRelativeAngle this 0)
    
    (let ()
      (let/ec jreturn
        (void))))
(define (LurchAI.jnew_2 _ownerLayerInterface _gameInput)
  (JR.clinitChain BasicAI%)
  (define this (new LurchAI% [jclass "LurchAI"]))
  (LurchAI.jinit_2 this _ownerLayerInterface _gameInput)
  this)



