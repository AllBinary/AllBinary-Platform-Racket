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
;; package org.allbinary.game.layer.waypoint

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define WaypointLayerInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.waypoint.WaypointLayerInterface")
    (define/public (jm_init_2 _geographicMapCellHistory _geographicMapCellPositionBasicArrayList)
      (raise (JR.newException "AbstractMethodError" "init")))
    (define/public (jm_getMoveOutOfBuildAreaPath_1 _geographicMapCellPosition)
      (raise (JR.newException "AbstractMethodError" "getMoveOutOfBuildAreaPath")))
    (define/public (jm_setClosestGeographicMapCellHistory_1 _pathsList)
      (raise (JR.newException "AbstractMethodError" "setClosestGeographicMapCellHistory")))
    (define/public (jm_teleportTo_1 _geographicMapCellPosition)
      (raise (JR.newException "AbstractMethodError" "teleportTo")))
    (define/public (jm_setLoad_1 _resource)
      (raise (JR.newException "AbstractMethodError" "setLoad")))
    (define/public (jm_getSurroundingGeographicMapCellPositionList_0)
      (raise (JR.newException "AbstractMethodError" "getSurroundingGeographicMapCellPositionList")))
    (define/public (jm_isSelected_0)
      (raise (JR.newException "AbstractMethodError" "isSelected")))
    (define/public (jm_shouldAddWaypointFromBuilding_0)
      (raise (JR.newException "AbstractMethodError" "shouldAddWaypointFromBuilding")))
    (define/public (jm_isShowMoreCaptionStates_0)
      (raise (JR.newException "AbstractMethodError" "isShowMoreCaptionStates")))
    (define/public (jm_trackTo_1 _reason)
      (raise (JR.newException "AbstractMethodError" "trackTo")))
    (define/public (jm_trackToDXY_2 _dx _dy)
      (raise (JR.newException "AbstractMethodError" "trackToDXY")))
    (define/public (jm_buildingChase_2 _allbinaryLayer _cellPosition)
      (raise (JR.newException "AbstractMethodError" "buildingChase")))
    (define/public (jm_getTrackingEvent_0)
      (raise (JR.newException "AbstractMethodError" "getTrackingEvent")))
    (define/public (jm_allStop_0)
      (raise (JR.newException "AbstractMethodError" "allStop")))
    (define/public (jm_isWaypointListEmptyOrOnlyTargets_0)
      (raise (JR.newException "AbstractMethodError" "isWaypointListEmptyOrOnlyTargets")))
    (define/public (jm_getCurrentGeographicMapCellPosition_0)
      (raise (JR.newException "AbstractMethodError" "getCurrentGeographicMapCellPosition")))
    (define/public (jm_getTopLeftGeographicMapCellPosition_0)
      (raise (JR.newException "AbstractMethodError" "getTopLeftGeographicMapCellPosition")))
    (define/public (jm_getCaptionAnimationHelper_0)
      (raise (JR.newException "AbstractMethodError" "getCaptionAnimationHelper")))
    (define/public (jm_getWaypointBehavior_0)
      (raise (JR.newException "AbstractMethodError" "getWaypointBehavior")))
    (define/public (jm_getWaypointLogHelper_0)
      (raise (JR.newException "AbstractMethodError" "getWaypointLogHelper")))
    (define/public (jm_getWaypoint2LogHelper_0)
      (raise (JR.newException "AbstractMethodError" "getWaypoint2LogHelper")))
    (define/public (jm_getWaypointRunnableLogHelper_0)
      (raise (JR.newException "AbstractMethodError" "getWaypointRunnableLogHelper")))))
(define (WaypointLayerInterface.jclassValue) WaypointLayerInterface%)
(JR.registerType "WaypointLayerInterface" WaypointLayerInterface%)

(define (WaypointLayerInterface.jinit_0 this)
  (void))
(define (WaypointLayerInterface.jnew_0)
  (define this (new WaypointLayerInterface% [jclass "WaypointLayerInterface"]))
  (WaypointLayerInterface.jinit_0 this)
  this)



