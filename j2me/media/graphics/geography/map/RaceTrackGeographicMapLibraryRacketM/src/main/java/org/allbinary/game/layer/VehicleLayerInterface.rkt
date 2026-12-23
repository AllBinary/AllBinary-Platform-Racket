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
  "../../../../org/allbinary/layer/LayerInterface.rkt"
  "./VehiclePropertiesCompositeInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/layer/LayerInterface.rkt"))
(provide (all-from-out "./VehiclePropertiesCompositeInterface.rkt"))

(define VehicleLayerInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.VehicleLayerInterface")
    (define/public (jm_getGameKeyEventList_0)
      (raise (JR.newException "AbstractMethodError" "getGameKeyEventList")))
    (define/public (jm_getSpeedBasicDecimal_0)
      (raise (JR.newException "AbstractMethodError" "getSpeedBasicDecimal")))
    (define/public (jm_isReadyForExplosion_0)
      (raise (JR.newException "AbstractMethodError" "isReadyForExplosion")))
    (define/public (jm_getRotationAnimationInterface_0)
      (raise (JR.newException "AbstractMethodError" "getRotationAnimationInterface")))
    (define/public (jm_setRotationAnimationInterface_1 _animationInterface)
      (raise (JR.newException "AbstractMethodError" "setRotationAnimationInterface")))
    (define/public (jm_isDestroyed_0)
      (raise (JR.newException "AbstractMethodError" "isDestroyed")))
    (define/public (jm_isFinish_0)
      (raise (JR.newException "AbstractMethodError" "isFinish")))
    (define/public (jm_getFinalPosition_0)
      (raise (JR.newException "AbstractMethodError" "getFinalPosition")))
    (define/public (jm_handleFinish_0)
      (raise (JR.newException "AbstractMethodError" "handleFinish")))
    (define/public (jm_getGeographicMapCellPositionTracking_0)
      (raise (JR.newException "AbstractMethodError" "getGeographicMapCellPositionTracking")))
    (define/public (jm_getGeographicMapCellHistoryArray_0)
      (raise (JR.newException "AbstractMethodError" "getGeographicMapCellHistoryArray")))
    (define/public (jm_setGeographicMapCellHistoryArray_1 _geographicMapCellHistory)
      (raise (JR.newException "AbstractMethodError" "setGeographicMapCellHistoryArray")))))
(define (VehicleLayerInterface.jclassValue) VehicleLayerInterface%)
(JR.registerType "VehicleLayerInterface" VehicleLayerInterface%)

(define (VehicleLayerInterface.jinit_0 this)
  (void))
(define (VehicleLayerInterface.jnew_0)
  (define this (new VehicleLayerInterface% [jclass "VehicleLayerInterface"]))
  (VehicleLayerInterface.jinit_0 this)
  this)



