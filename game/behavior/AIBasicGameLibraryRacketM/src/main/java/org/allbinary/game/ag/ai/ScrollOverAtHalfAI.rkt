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

(define ScrollOverAtHalfAI%
  (class BasicAI%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.ai.ScrollOverAtHalfAI")
    (define/override (jm_processAI_1 _allBinaryLayerManager)
    (let ([_ownerLayerInterface JR.null][_x JR.null][_y JR.null][_halfWidth JR.null][_halfHeight JR.null][_displayInfo JR.null])
      (let/ec jreturn
        (set! _ownerLayerInterface (JR.send this jm_getOwnerLayerInterface_0))
        (set! _x (JR.send _ownerLayerInterface jm_getXP_0))
        (set! _y (JR.send _ownerLayerInterface jm_getYP_0))
        (set! _halfWidth (JR.send _ownerLayerInterface jm_getHalfWidth_0))
        (set! _halfHeight (JR.send _ownerLayerInterface jm_getHalfHeight_0))
        (set! _displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (when (> _x (JR.i32 (- (JR.send _displayInfo jm_getLastWidth_0) _halfWidth)))
            (begin
            (JR.send _ownerLayerInterface jm_setPosition_3 (JR.i32 (+ _halfWidth 1)) _y (JR.send _ownerLayerInterface jm_getZP_0))))
        (when (> _y (JR.i32 (- (JR.send _displayInfo jm_getLastHeight_0) _halfHeight)))
            (begin
            (JR.send _ownerLayerInterface jm_setPosition_3 _x (JR.i32 (+ _halfHeight 1)) (JR.send _ownerLayerInterface jm_getZP_0))))
        (when (< _x (JR.i32 (- _halfWidth)))
            (begin
            (JR.send _ownerLayerInterface jm_setPosition_3 (JR.i32 (- (JR.send _displayInfo jm_getLastWidth_0) _halfWidth)) _y (JR.send _ownerLayerInterface jm_getZP_0))))
        (when (< _y (JR.i32 (- _halfHeight)))
            (begin
            (JR.send _ownerLayerInterface jm_setPosition_3 _x (JR.i32 (- (JR.send _displayInfo jm_getLastHeight_0) _halfHeight)) (JR.send _ownerLayerInterface jm_getZP_0)))))))))
(define (ScrollOverAtHalfAI.jclassValue) ScrollOverAtHalfAI%)
(JR.registerType "ScrollOverAtHalfAI" ScrollOverAtHalfAI%)

(JR.registerClass! ScrollOverAtHalfAI% BasicAI% #f)

(define (ScrollOverAtHalfAI.jinit_2 this _ownerLayerInterface _gameInput)
  (BasicAI.jinit_2 this _ownerLayerInterface _gameInput)
    (let ()
      (let/ec jreturn
        (void))))
(define (ScrollOverAtHalfAI.jnew_2 _ownerLayerInterface _gameInput)
  (JR.clinitChain BasicAI%)
  (define this (new ScrollOverAtHalfAI% [jclass "ScrollOverAtHalfAI"]))
  (ScrollOverAtHalfAI.jinit_2 this _ownerLayerInterface _gameInput)
  this)



