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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/game/combat/destroy/DestroyableInterface.rkt"
  "../../../../org/allbinary/game/identification/GroupInterfaceCompositeInterface.rkt"
  "../../../../org/allbinary/game/input/GameKeyEventSourceInterface.rkt"
  "../../../../org/allbinary/game/layer/waypoint/WaypointLayerInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/game/layer/waypoint/WaypointLayerInterface.rkt"))
(provide (all-from-out "../../../../org/allbinary/game/input/GameKeyEventSourceInterface.rkt"))
(provide (all-from-out "../../../../org/allbinary/game/identification/GroupInterfaceCompositeInterface.rkt"))
(provide (all-from-out "../../../../org/allbinary/game/combat/destroy/DestroyableInterface.rkt"))

(define PathFindingLayerInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.PathFindingLayerInterface")
    (define/public (jm_getEndGeographicMapCellPositionList_0)
      (raise (JR.newException "AbstractMethodError" "getEndGeographicMapCellPositionList")))
    (define/public (jm_shouldHandleStartSameAsEnd_0)
      (raise (JR.newException "AbstractMethodError" "shouldHandleStartSameAsEnd")))
    (define/public (jm_getGeographicMapCellPositionArea_0)
      (raise (JR.newException "AbstractMethodError" "getGeographicMapCellPositionArea")))
    (define/public (jm_getHudPaintable_0)
      (raise (JR.newException "AbstractMethodError" "getHudPaintable")))
    (define/public (jm_handleCost_1 _ownerLayer)
      (raise (JR.newException "AbstractMethodError" "handleCost")))
    (define/public (jm_getParentLayer_0)
      (raise (JR.newException "AbstractMethodError" "getParentLayer")))
    (define/public (jm_getRTSLayer2LogHelper_0)
      (raise (JR.newException "AbstractMethodError" "getRTSLayer2LogHelper")))
    (define/public (jm_setTarget_1 _targetGameLayer)
      (raise (JR.newException "AbstractMethodError" "setTarget")))))
(define (PathFindingLayerInterface.jclassValue) PathFindingLayerInterface%)
(JR.registerType "PathFindingLayerInterface" PathFindingLayerInterface%)

(define (PathFindingLayerInterface.jinit_0 this)
  (void))
(define (PathFindingLayerInterface.jnew_0)
  (define this (new PathFindingLayerInterface% [jclass "PathFindingLayerInterface"]))
  (PathFindingLayerInterface.jinit_0 this)
  this)



