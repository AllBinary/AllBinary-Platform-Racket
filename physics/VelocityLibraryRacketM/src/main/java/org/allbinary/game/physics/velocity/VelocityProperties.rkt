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
;; package org.allbinary.game.physics.velocity

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./BasicVelocityProperties.rkt"
  "./VelocityInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./BasicVelocityProperties.rkt"))
(provide (all-from-out "./VelocityInterface.rkt"))

(define VelocityProperties%
  (class BasicVelocityProperties%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.physics.velocity.VelocityProperties")
    (field [f_maxForwardVelocity 0])
    (field [f_maxReverseVelocity 0])
    (define/public (jm_getMaxForwardVelocity_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_maxForwardVelocity this)))))
    (define/public (jm_setMaxForwardVelocity_1 _maxForwardVelocity)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_maxForwardVelocity this _maxForwardVelocity))))
    (define/public (jm_getMaxReverseVelocity_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_maxReverseVelocity this)))))
    (define/public (jm_setMaxReverseVelocity_1 _maxReverseVelocity)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_maxReverseVelocity this _maxReverseVelocity))))
    (define/public (jm_limitMaxXYForwardVelocity_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_limitMaxXYVelocity_1 (JR.send this jm_getMaxForwardVelocity_0)))))
    (define/public (jm_limitMaxXYReverseVelocity_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_limitMaxXYVelocity_1 (JR.send this jm_getMaxReverseVelocity_0)))))
    (define/public (jm_limitMaxYForwardVelocity_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_limitMaxYVelocity_1 (JR.send this jm_getMaxForwardVelocity_0)))))
    (define/public (jm_limitMaxYReverseVelocity_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_limitMaxYVelocity_1 (JR.send this jm_getMaxReverseVelocity_0)))))
    (define/public (jm_limitMaxXForwardVelocity_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_limitMaxXVelocity_1 (JR.send this jm_getMaxForwardVelocity_0)))))
    (define/public (jm_limitMaxXReverseVelocity_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_limitMaxXVelocity_1 (JR.send this jm_getMaxReverseVelocity_0)))))
    (define/public (jm_isOverXYMaxForwardVelocity_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_isOverXYMaxVelocity_1 (JR.send this jm_getMaxForwardVelocity_0))))))
    (define/public (jm_isOverXYMaxReverseVelocity_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_isOverXYMaxVelocity_1 (JR.send this jm_getMaxReverseVelocity_0))))))
    (define/public (jm_limitXYToForwardAndReverseMaxVelocity_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_limitMaxXYForwardVelocity_0)
        (JR.send this jm_limitMaxXYReverseVelocity_0))))
    (define/public (jm_limitMaxXYVelocity_1 _maxVelocity)
    (let ()
      (let/ec jreturn
        (JR.send this jm_limitMaxXVelocity_1 _maxVelocity)
        (JR.send this jm_limitMaxYVelocity_1 _maxVelocity))))
    (define/public (jm_limitMaxPositiveYVelocity_1 _maxVelocity)
    (let ()
      (let/ec jreturn
        (when (> (JR.send (JR.get-field f_velocityYBasicDecimal this) jm_getUnscaled_0) _maxVelocity)
            (begin
            (JR.send (JR.get-field f_velocityYBasicDecimal this) jm_setint_1 _maxVelocity))))))
    (define/public (jm_limitMaxNegativeYVelocity_1 _maxVelocity)
    (let ()
      (let/ec jreturn
        (when (< (JR.send (JR.get-field f_velocityYBasicDecimal this) jm_getUnscaled_0) (JR.i32 (- _maxVelocity)))
            (begin
            (JR.send (JR.get-field f_velocityYBasicDecimal this) jm_setint_1 (JR.i32 (- _maxVelocity))))))))
    (define/public (jm_limitMaxYVelocity_1 _maxVelocity)
    (let ()
      (let/ec jreturn
        (JR.send this jm_limitMaxPositiveYVelocity_1 _maxVelocity)
        (JR.send this jm_limitMaxNegativeYVelocity_1 _maxVelocity))))
    (define/public (jm_limitMaxXVelocity_1 _maxVelocity)
    (let ()
      (let/ec jreturn
        (when (> (JR.send (JR.get-field f_velocityXBasicDecimal this) jm_getUnscaled_0) _maxVelocity)
            (begin
            (JR.send (JR.get-field f_velocityXBasicDecimal this) jm_setint_1 _maxVelocity)))
        (when (< (JR.send (JR.get-field f_velocityXBasicDecimal this) jm_getUnscaled_0) (JR.i32 (- _maxVelocity)))
            (begin
            (JR.send (JR.get-field f_velocityXBasicDecimal this) jm_setint_1 (JR.i32 (- _maxVelocity))))))))
    (define/public (jm_isOverXYMaxVelocity_1 _maxVelocity)
    (let ()
      (let/ec jreturn
        (when (> (JR.send (JR.get-field f_velocityXBasicDecimal this) jm_getUnscaled_0) _maxVelocity)
            (begin
            (jreturn #t)))
        (when (< (JR.send (JR.get-field f_velocityXBasicDecimal this) jm_getUnscaled_0) (JR.i32 (- _maxVelocity)))
            (begin
            (jreturn #t)))
        (when (> (JR.send (JR.get-field f_velocityYBasicDecimal this) jm_getUnscaled_0) _maxVelocity)
            (begin
            (jreturn #t)))
        (when (< (JR.send (JR.get-field f_velocityYBasicDecimal this) jm_getUnscaled_0) (JR.i32 (- _maxVelocity)))
            (begin
            (jreturn #t)))
        (jreturn #f))))
    (define/override (jm_setVelocityi_3 _magnitude _angle _otherAngle)
    (let ()
      (let/ec jreturn
        (super jm_setVelocityi_3 _magnitude _angle _otherAngle)
        (JR.send this jm_limitXYToForwardAndReverseMaxVelocity_0))))
    (define/override (jm_addVelocityi_3 _magnitude _angle _otherAngle)
    (let ()
      (let/ec jreturn
        (super jm_addVelocityi_3 _magnitude _angle _otherAngle)
        (JR.send this jm_limitXYToForwardAndReverseMaxVelocity_0))))))
(define (VelocityProperties.jclassValue) VelocityProperties%)
(JR.registerType "VelocityProperties" VelocityProperties%)

(JR.registerClass! VelocityProperties% BasicVelocityProperties% #f)

(define VelocityProperties.jcell_NULL_VELOCITY_PROPERTIES 'jnone)
(define (VelocityProperties.jstatic_NULL_VELOCITY_PROPERTIES)
  (JR.clinitChain BasicVelocityProperties%)
  (when (eq? VelocityProperties.jcell_NULL_VELOCITY_PROPERTIES 'jnone) (set! VelocityProperties.jcell_NULL_VELOCITY_PROPERTIES (VelocityProperties.jnew_2 0 0)))
  VelocityProperties.jcell_NULL_VELOCITY_PROPERTIES)
(define (VelocityProperties.jsetstatic_NULL_VELOCITY_PROPERTIES value)
  (JR.clinitChain BasicVelocityProperties%) (set! VelocityProperties.jcell_NULL_VELOCITY_PROPERTIES value))

(define (VelocityProperties.jinit_2 this _maxForwardVelocity _maxReverseVelocity)
  (BasicVelocityProperties.jinit_0 this)
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setMaxForwardVelocity_1 _maxForwardVelocity)
        (JR.send this jm_setMaxReverseVelocity_1 _maxReverseVelocity))))
(define (VelocityProperties.jnew_2 _maxForwardVelocity _maxReverseVelocity)
  (JR.clinitChain BasicVelocityProperties%)
  (define this (new VelocityProperties% [jclass "VelocityProperties"]))
  (VelocityProperties.jinit_2 this _maxForwardVelocity _maxReverseVelocity)
  this)



