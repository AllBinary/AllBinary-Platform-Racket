#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary.game.behavior.topview

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/layer/behavior/GameLayerBehavior.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/layer/behavior/GameLayerBehavior.rkt"))

(define TopViewGameLayerBehavior%
  (class GameLayerBehavior%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.behavior.topview.TopViewGameLayerBehavior")
    (field [f_maxGravityActionIndex 0])
    (field [f_isJumpAction #f])
    (field [f_isJumpOver #f])
    (field [f_isFallingWithoutJumpAttempt #f])
    (field [f_gravityActionIndex 0])
    (define/public (jm_gravity_0)
    (let ()
      (let/ec jreturn
        (when (= (JR.get-field f_gravityActionIndex this) 0)
            (begin
            (JR.update! (JR.get-field f_gravityActionIndex this) jold (JR.i32 (+ jold 1)))
            (JR.set-field! f_isFallingWithoutJumpAttempt this #t))))))
    (define/public (jm_land_1 _velocityProperties)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send _velocityProperties jm_getVelocityYBasicDecimalP_0) jm_setint_1 0)
        (JR.send this jm_landReset_0))))
    (define/public (jm_landReset_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_gravityActionIndex this 0)
        (JR.set-field! f_isFallingWithoutJumpAttempt this #f)
        (JR.set-field! f_isJumpAction this #t)
        (JR.set-field! f_isJumpOver this #f))))
    (define/public (jm_up_4 _velocityProperties _acceleration _jumpBehavior _accelerationMultiplier)
    (let ([_acceleration2 JR.null])
      (let/ec jreturn
        (if (not (JR.get-field f_isJumpOver this))
            (begin
            (if (< (JR.get-field f_gravityActionIndex this) (JR.get-field f_maxGravityActionIndex this))
                (begin
                (set! _acceleration2 (JR.i32 (* (JR.i32 (- (JR.send _acceleration jm_getForward_0))) _accelerationMultiplier)))
                (JR.send (JR.send _velocityProperties jm_getVelocityYBasicDecimalP_0) jm_addint_1 _acceleration2)
                (JR.send _velocityProperties jm_limitXYToForwardAndReverseMaxVelocity_0)
                (JR.update! (JR.get-field f_gravityActionIndex this) jold (JR.i32 (+ jold 1))))
                (begin
                (void))))
            (begin
            (void)))
        (when (JR.get-field f_isJumpAction this)
            (begin
            (JR.send _jumpBehavior jm_process_0)
            (JR.set-field! f_isJumpAction this #f))))))
    (define/public (jm_inputFrames_1 _velocityProperties)
    (let ()
      (let/ec jreturn
        (when (and (> (JR.get-field f_gravityActionIndex this) 0) (> (JR.send (JR.send _velocityProperties jm_getVelocityYBasicDecimalP_0) jm_getUnscaled_0) 0))
            (begin
            (JR.set-field! f_isJumpOver this #t))))))))
(define (TopViewGameLayerBehavior.jclassValue) TopViewGameLayerBehavior%)
(JR.registerType "TopViewGameLayerBehavior" TopViewGameLayerBehavior%)

(JR.registerClass! TopViewGameLayerBehavior% GameLayerBehavior% #f)

(define (TopViewGameLayerBehavior.jinit_1 this _maxGravityActionIndex)
  (GameLayerBehavior.jinit_0 this)
    
    (set-field! f_isJumpAction this #t)
    (set-field! f_isJumpOver this #f)
    (set-field! f_isFallingWithoutJumpAttempt this #f)
    (set-field! f_gravityActionIndex this 0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_maxGravityActionIndex this _maxGravityActionIndex))))
(define (TopViewGameLayerBehavior.jnew_1 _maxGravityActionIndex)
  (JR.clinitChain GameLayerBehavior%)
  (define this (new TopViewGameLayerBehavior% [jclass "TopViewGameLayerBehavior"]))
  (TopViewGameLayerBehavior.jinit_1 this _maxGravityActionIndex)
  this)



