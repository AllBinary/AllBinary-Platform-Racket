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

(define WaypointLogHelper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.waypoint.WaypointLogHelper")
    (define/public (jm_onWaypointEvent_2 _associatedAdvancedRTSGameLayer _advancedRTSGameLayer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_addWaypointFromBuilding_2 _associatedAdvancedRTSGameLayer _advancedRTSGameLayer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_addWaypointFromBuildingList_3 _associatedAdvancedRTSGameLayer _advancedRTSGameLayer _list)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_insertWaypoint_4 _associatedAdvancedRTSGameLayer _index _rtsLayer _waypointName)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_insertWaypointList_5 _associatedAdvancedRTSGameLayer _index _rtsLayer _waypointName _list)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setRandomGeographicMapCellHistoryList_2 _associatedAdvancedRTSGameLayer _pathsList)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_moveAwayFromBuilding_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_needToMove_2 _associatedAdvancedRTSGameLayer _unitWaypointBehavior)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setRandomGeographicMapCellHistory_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setCurrentPathGeographicMapCellPosition_3 _associatedAdvancedRTSGameLayer _existingCurrentPathGeographicMapCellPosition _currentPathGeographicMapCellPosition)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setNextUnvisitedPathGeographicMapCellPosition_3 _associatedAdvancedRTSGameLayer _existingNextUnvisitedPathGeographicMapCellPosition _nextUnvisitedPathGeographicMapCellPosition)
    (let ()
      (let/ec jreturn (void))))))
(define (WaypointLogHelper.jclassValue) WaypointLogHelper%)
(JR.registerType "WaypointLogHelper" WaypointLogHelper%)

(define WaypointLogHelper.jcell_instance 'jnone)
(define (WaypointLogHelper.jstatic_instance)
  (when (eq? WaypointLogHelper.jcell_instance 'jnone) (set! WaypointLogHelper.jcell_instance (WaypointLogHelper.jnew_0)))
  WaypointLogHelper.jcell_instance)
(define (WaypointLogHelper.jsetstatic_instance value) (set! WaypointLogHelper.jcell_instance value))

(define (WaypointLogHelper.jinit_0 this)
  (void))
(define (WaypointLogHelper.jnew_0)
  (define this (new WaypointLogHelper% [jclass "WaypointLogHelper"]))
  (WaypointLogHelper.jinit_0 this)
  this)

(define (WaypointLogHelper.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (WaypointLogHelper.jstatic_instance)))))



