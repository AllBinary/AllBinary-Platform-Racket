#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
  "./PathFindingLayerInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./PathFindingLayerInterface.rkt"))

(define NullPathFindingLayer%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.NullPathFindingLayer")
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getEndGeographicMapCellPositionList_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_shouldHandleStartSameAsEnd_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getGeographicMapCellPositionArea_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getHudPaintable_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_handleCost_1 _ownerLayer)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getParentLayer_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getRTSLayer2LogHelper_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_setTarget_1 _targetGameLayer)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_init_2 _geographicMapCellHistory _geographicMapCellPositionBasicArrayList)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getMoveOutOfBuildAreaPath_1 _geographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_setClosestGeographicMapCellHistory_1 _pathsList)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_teleportTo_1 _geographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_setLoad_1 _resource)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getSurroundingGeographicMapCellPositionList_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_isSelected_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_shouldAddWaypointFromBuilding_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_isShowMoreCaptionStates_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_trackTo_1 _reason)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_trackToDXY_2 _dx _dy)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_buildingChase_2 _allbinaryLayer _cellPosition)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getTrackingEvent_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_allStop_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_isWaypointListEmptyOrOnlyTargets_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getCurrentGeographicMapCellPosition_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getTopLeftGeographicMapCellPosition_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getCaptionAnimationHelper_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getWaypointBehavior_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getWaypointLogHelper_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getWaypoint2LogHelper_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getWaypointRunnableLogHelper_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getGroupInterface_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_isDestroyed_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getSourceId_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (NullPathFindingLayer.jclassValue) NullPathFindingLayer%)
(JR.registerType "NullPathFindingLayer" NullPathFindingLayer%)

(define NullPathFindingLayer.jcell_NULL_PATH_FINDING_LAYER 'jnone)
(define (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER)
  (when (eq? NullPathFindingLayer.jcell_NULL_PATH_FINDING_LAYER 'jnone) (set! NullPathFindingLayer.jcell_NULL_PATH_FINDING_LAYER (NullPathFindingLayer.jnew_0)))
  NullPathFindingLayer.jcell_NULL_PATH_FINDING_LAYER)
(define (NullPathFindingLayer.jsetstatic_NULL_PATH_FINDING_LAYER value) (set! NullPathFindingLayer.jcell_NULL_PATH_FINDING_LAYER value))

(define (NullPathFindingLayer.jinit_0 this)
  (void))
(define (NullPathFindingLayer.jnew_0)
  (define this (new NullPathFindingLayer% [jclass "NullPathFindingLayer"]))
  (NullPathFindingLayer.jinit_0 this)
  this)



