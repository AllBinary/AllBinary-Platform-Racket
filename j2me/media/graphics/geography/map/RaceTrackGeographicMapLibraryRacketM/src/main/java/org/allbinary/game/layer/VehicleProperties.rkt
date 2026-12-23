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
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define VehicleProperties%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.VehicleProperties")
    (field [f_velocityProperties JR.null])
    (field [f_vehicleFrictionProperties JR.null])
    (define/public (jm_getVehicleFrictionProperties_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_vehicleFrictionProperties this)))))
    (define/public (jm_setVehicleFrictionProperties_1 _vehicleFrictionProperties)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_vehicleFrictionProperties this _vehicleFrictionProperties))))
    (define/public (jm_getVelocityProperties_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_velocityProperties this)))))))
(define (VehicleProperties.jclassValue) VehicleProperties%)
(JR.registerType "VehicleProperties" VehicleProperties%)

(define (VehicleProperties.jinit_2 this _velocityProperties _vehicleFrictionProperties)
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_velocityProperties this _velocityProperties)
        (JR.set-field! f_vehicleFrictionProperties this _vehicleFrictionProperties))))
(define (VehicleProperties.jnew_2 _velocityProperties _vehicleFrictionProperties)
  (define this (new VehicleProperties% [jclass "VehicleProperties"]))
  (VehicleProperties.jinit_2 this _velocityProperties _vehicleFrictionProperties)
  this)



