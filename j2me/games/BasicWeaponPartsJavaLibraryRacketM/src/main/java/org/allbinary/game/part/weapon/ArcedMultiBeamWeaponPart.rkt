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
;; package org.allbinary.game.part.weapon

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./BasicWeaponPart.rkt")
(lazy-require ["../../../../../org/allbinary/math/AngleFactory.rkt" (AngleFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./BasicWeaponPart.rkt"))

(define ArcedMultiBeamWeaponPart%
  (class BasicWeaponPart%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.part.weapon.ArcedMultiBeamWeaponPart")
    (field [f_weaponLayerCircularStaticPool JR.null])
    (field [f_total 0])
    (field [f_TOTAL_ANGLE 0])
    (define/override (jm_processScore_5 _allbinaryLayerManager _angle _otherAngle _weaponProperties _scoreableInterface)
    (let ([_increment JR.null][_minAngle JR.null][_next JR.null][_weaponLayer JR.null][_index JR.null])
      (let/ec jreturn
        (set! _increment (JR.castIntegral 'SHORT (JR.idiv (JR.i32 (- (JR.get-field f_total this) 1)) (JR.get-field f_TOTAL_ANGLE this))))
        (set! _minAngle (JR.castIntegral 'SHORT (JR.i32 (- _angle (arithmetic-shift (JR.i32 (* _increment (JR.get-field f_total this))) (- (bitwise-and 1 31)))))))
        (set! _next 0)
        (set! _weaponLayer JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.get-field f_total this))
                (let/ec jcontinue
            (set! _weaponLayer (JR.send (JR.get-field f_weaponLayerCircularStaticPool this) jm_getInstanceWeaponLayer_8 (JR.send this jm_getOwnerLayerInterface_0) (JR.send (JR.get-field f_relativeRelationship this) jm_getX_0) (JR.send (JR.get-field f_relativeRelationship this) jm_getY_0) 0 (JR.castIntegral 'INT (JR.i32 (+ _minAngle _increment))) (JR.castIntegral 'INT _otherAngle) _weaponProperties _scoreableInterface))
            (JR.send _allbinaryLayerManager jm_append_1 _weaponLayer)
            (set! _next (JR.i32 (+ _next _increment))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (ArcedMultiBeamWeaponPart.jclassValue) ArcedMultiBeamWeaponPart%)
(JR.registerType "ArcedMultiBeamWeaponPart" ArcedMultiBeamWeaponPart%)

(JR.registerClass! ArcedMultiBeamWeaponPart% BasicWeaponPart% #f)

(define (ArcedMultiBeamWeaponPart.jinit_7 this _animationInterface _sourceLayerInterface _weaponLayerCircularStaticPool _total _weaponProperties _scoreableInterface _relativeRelationship)
  (BasicWeaponPart.jinit_5 this _animationInterface _sourceLayerInterface _weaponProperties _scoreableInterface _relativeRelationship)
    
    
    (set-field! f_TOTAL_ANGLE this (JR.castIntegral 'INT (JR.get-field f_TOTAL_ANGLE (AngleFactory.jm_getInstance_0))))
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_total this _total)
        (JR.set-field! f_weaponLayerCircularStaticPool this _weaponLayerCircularStaticPool))))
(define (ArcedMultiBeamWeaponPart.jnew_7 _animationInterface _sourceLayerInterface _weaponLayerCircularStaticPool _total _weaponProperties _scoreableInterface _relativeRelationship)
  (JR.clinitChain BasicWeaponPart%)
  (define this (new ArcedMultiBeamWeaponPart% [jclass "ArcedMultiBeamWeaponPart"]))
  (ArcedMultiBeamWeaponPart.jinit_7 this _animationInterface _sourceLayerInterface _weaponLayerCircularStaticPool _total _weaponProperties _scoreableInterface _relativeRelationship)
  this)



