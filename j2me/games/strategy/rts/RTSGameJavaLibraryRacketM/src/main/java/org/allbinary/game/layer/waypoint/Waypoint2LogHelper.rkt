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

(define Waypoint2LogHelper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.waypoint.Waypoint2LogHelper")
    (define/public (jm_initRange_3 _associatedAdvancedRTSGameLayer _closeRange _sensorRange)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_processPossibleTarget_6 _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _layerInterface _anotherTargetDistance _isShorterThanCurrentTargetDistance _isCurrentTargetDestroyed)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_processSetTarget_4 _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _layerInterface _anotherTargetDistance)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_processPossibleTargetCloser_4 _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _layerInterface _anotherTargetDistance)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setTarget_4 _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _layerInterface _anotherTargetDistance)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setTargetPath_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_setTargetPathIgnoreNewPath_2 _associatedAdvancedRTSGameLayer _unitWaypointBehavior2)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_processWaypoint_4 _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _targetLayer _size)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_processWaypointTracked_2 _associatedAdvancedRTSGameLayer _unitWaypointBehavior2)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_processWaypointTrackedVisit_2 _associatedAdvancedRTSGameLayer _geographicMapCellPosition)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_processWaypointTrackedWithoutProgress_2 _associatedAdvancedRTSGameLayer _reason)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_wander_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_targetDestroyed_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_processTargeting_3 _associatedAdvancedRTSGameLayer _dx _dy)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_processTargetingNonWayPoint_3 _associatedAdvancedRTSGameLayer _dx _dy)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_removeWaypoint_4 _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _waypointLayer _reason)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_removeWaypointList_3 _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _list)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_removeWaypointClear_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_clearTarget_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_addWaypointFromUser_2 _associatedAdvancedRTSGameLayer _advancedRTSGameLayer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_targetMovedSoRetarget_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn (void))))))
(define (Waypoint2LogHelper.jclassValue) Waypoint2LogHelper%)
(JR.registerType "Waypoint2LogHelper" Waypoint2LogHelper%)

(define Waypoint2LogHelper.jcell_instance 'jnone)
(define (Waypoint2LogHelper.jstatic_instance)
  (when (eq? Waypoint2LogHelper.jcell_instance 'jnone) (set! Waypoint2LogHelper.jcell_instance (Waypoint2LogHelper.jnew_0)))
  Waypoint2LogHelper.jcell_instance)
(define (Waypoint2LogHelper.jsetstatic_instance value) (set! Waypoint2LogHelper.jcell_instance value))

(define (Waypoint2LogHelper.jinit_0 this)
  (void))
(define (Waypoint2LogHelper.jnew_0)
  (define this (new Waypoint2LogHelper% [jclass "Waypoint2LogHelper"]))
  (Waypoint2LogHelper.jinit_0 this)
  this)

(define (Waypoint2LogHelper.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (Waypoint2LogHelper.jstatic_instance)))))



