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

(define VehiclePropertiesCompositeInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.VehiclePropertiesCompositeInterface")
    (define/public (jm_getVehicleProperties_0)
      (raise (JR.newException "AbstractMethodError" "getVehicleProperties")))))
(define (VehiclePropertiesCompositeInterface.jclassValue) VehiclePropertiesCompositeInterface%)
(JR.registerType "VehiclePropertiesCompositeInterface" VehiclePropertiesCompositeInterface%)

(define (VehiclePropertiesCompositeInterface.jinit_0 this)
  (void))
(define (VehiclePropertiesCompositeInterface.jnew_0)
  (define this (new VehiclePropertiesCompositeInterface% [jclass "VehiclePropertiesCompositeInterface"]))
  (VehiclePropertiesCompositeInterface.jinit_0 this)
  this)



