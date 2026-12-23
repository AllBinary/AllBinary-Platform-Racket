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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/game/physics/FrictionProperties.rkt")
(lazy-require ["../../../../org/allbinary/game/physics/friction/FrictionData.rkt" (FrictionData.jm_getFrictionDenominator_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/game/physics/FrictionProperties.rkt"))

(define VehicleFrictionProperties%
  (class FrictionProperties%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.VehicleFrictionProperties")
    (field [f_TIRE_FRICTION_NOMINATOR 0])
    (field [f_BRAKE_FRICTION_NOMINATOR 0])
    (field [f_AIR_FRICTION_NOMINATOR 0])
    (field [f_CRASH_FRICTION_NOMINATOR 0])
    (define/public (jm_getTireFrictionNominator_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_TIRE_FRICTION_NOMINATOR this)))))
    (define/public (jm_getBrakeFrictionNominator_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_BRAKE_FRICTION_NOMINATOR this)))))
    (define/public (jm_getAirFrictionNominator_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_AIR_FRICTION_NOMINATOR this)))))
    (define/public (jm_getCrashFrictionNominator_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_CRASH_FRICTION_NOMINATOR this)))))))
(define (VehicleFrictionProperties.jclassValue) VehicleFrictionProperties%)
(JR.registerType "VehicleFrictionProperties" VehicleFrictionProperties%)

(JR.registerClass! VehicleFrictionProperties% FrictionProperties% #f)

(define (VehicleFrictionProperties.jinit_4 this _tireFriction _brakeFriction _airFriction _crashFriction)
  (FrictionProperties.jinit_0 this)
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_TIRE_FRICTION_NOMINATOR this (JR.i32 (- (FrictionData.jm_getFrictionDenominator_0) _tireFriction)))
        (JR.set-field! f_BRAKE_FRICTION_NOMINATOR this (JR.i32 (- (FrictionData.jm_getFrictionDenominator_0) _brakeFriction)))
        (JR.set-field! f_AIR_FRICTION_NOMINATOR this (JR.i32 (- (FrictionData.jm_getFrictionDenominator_0) _airFriction)))
        (JR.set-field! f_CRASH_FRICTION_NOMINATOR this (JR.i32 (- (FrictionData.jm_getFrictionDenominator_0) _crashFriction))))))
(define (VehicleFrictionProperties.jnew_4 _tireFriction _brakeFriction _airFriction _crashFriction)
  (JR.clinitChain FrictionProperties%)
  (define this (new VehicleFrictionProperties% [jclass "VehicleFrictionProperties"]))
  (VehicleFrictionProperties.jinit_4 this _tireFriction _brakeFriction _airFriction _crashFriction)
  this)



