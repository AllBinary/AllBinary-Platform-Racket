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
(lazy-require ["../../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton.rkt" (DisplayInfoSingleton.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/ai/BasicAI.rkt"))

(define ScrollOverXImmediateYStopAI%
  (class BasicAI%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.ai.ScrollOverXImmediateYStopAI")
    (define/override (jm_processAI_1 _allBinaryLayerManager)
    (let ([_ownerLayerInterface JR.null][_x JR.null][_y JR.null][_x2 JR.null][_y2 JR.null][_width JR.null][_height JR.null][_displayInfo JR.null])
      (let/ec jreturn
        (set! _ownerLayerInterface (JR.send this jm_getOwnerLayerInterface_0))
        (set! _x (JR.send _ownerLayerInterface jm_getXP_0))
        (set! _y (JR.send _ownerLayerInterface jm_getYP_0))
        (set! _x2 (JR.send _ownerLayerInterface jm_getX2_0))
        (set! _y2 (JR.send _ownerLayerInterface jm_getY2_0))
        (set! _width (JR.send _ownerLayerInterface jm_getWidth_0))
        (set! _height (JR.send _ownerLayerInterface jm_getHeight_0))
        (set! _displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (when (> _x2 (JR.send _displayInfo jm_getLastWidth_0))
            (begin
            (JR.send _ownerLayerInterface jm_setPosition_3 0 _y (JR.send _ownerLayerInterface jm_getZP_0))))
        (when (> _y2 (JR.send _displayInfo jm_getLastHeight_0))
            (begin
            (JR.send _ownerLayerInterface jm_setPosition_3 _x (JR.i32 (- (JR.send _displayInfo jm_getLastHeight_0) _height)) (JR.send _ownerLayerInterface jm_getZP_0))))
        (when (< _x 0)
            (begin
            (JR.send _ownerLayerInterface jm_setPosition_3 (JR.i32 (- (JR.send _displayInfo jm_getLastWidth_0) _width)) _y (JR.send _ownerLayerInterface jm_getZP_0))))
        (when (< _y 0)
            (begin
            (JR.send _ownerLayerInterface jm_setPosition_3 _x 0 (JR.send _ownerLayerInterface jm_getZP_0)))))))))
(define (ScrollOverXImmediateYStopAI.jclassValue) ScrollOverXImmediateYStopAI%)
(JR.registerType "ScrollOverXImmediateYStopAI" ScrollOverXImmediateYStopAI%)

(JR.registerClass! ScrollOverXImmediateYStopAI% BasicAI% #f)

(define (ScrollOverXImmediateYStopAI.jinit_2 this _ownerLayerInterface _gameInput)
  (BasicAI.jinit_2 this _ownerLayerInterface _gameInput)
    (let ()
      (let/ec jreturn
        (void))))
(define (ScrollOverXImmediateYStopAI.jnew_2 _ownerLayerInterface _gameInput)
  (JR.clinitChain BasicAI%)
  (define this (new ScrollOverXImmediateYStopAI% [jclass "ScrollOverXImmediateYStopAI"]))
  (ScrollOverXImmediateYStopAI.jinit_2 this _ownerLayerInterface _gameInput)
  this)



