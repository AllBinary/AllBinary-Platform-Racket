#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2006 AllBinary 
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
  "../../../../../allbinary_java.rkt"
  "../../../../../java/lang/Integer.rkt"
  "./Waypoint.rkt")
(lazy-require ["../../../../../org/allbinary/media/audio/WorkSound.rkt" (WorkSound.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./Waypoint.rkt"))

(define WorkWaypoint%
  (class Waypoint%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.waypoint.WorkWaypoint")
    (define/override (jm_visit_1 _unitLayer)
      (if (and (JR.namedInstance? _unitLayer "UnitLayer")) (let () 
    (let ([_size JR.null][_occupyList JR.null][_outOfResources JR.null][_geologicalGeographicMapCellPosition JR.null][_geologicalResource JR.null][_maxResourceLoad JR.null][_index JR.null][_waypointInfoHudPaintable JR.null][_unitWaypointBehavior JR.null][_rtsLayer JR.null])
      (let/ec jreturn
        (when (not (eq? (vector-ref (JR.send _unitLayer jm_getGroupInterface_0) 0) (vector-ref (JR.send (JR.get-field f_ownerLayer this) jm_getGroupInterface_0) 0)))
            (begin
            (jreturn (void))))
        (set! _size (JR.send (JR.send this jm_getConnectedWaypointList_0) jm_size_0))
        (when (> _size 0)
            (begin
            (set! _occupyList (JR.send (JR.send (JR.get-field f_ownerLayer this) jm_getGeographicMapCellPositionArea_0) jm_getOccupyingGeographicMapCellPositionList_0))
            (set! _outOfResources #t)
            (set! _geologicalGeographicMapCellPosition JR.null)
            (set! _geologicalResource JR.null)
            (begin
                (set! _index (JR.send _occupyList jm_size_0))
                (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                    (let/ec jcontinue
                (set! _geologicalGeographicMapCellPosition (JR.send _occupyList jm_get_1 _index))
                (set! _geologicalResource (JR.send _geologicalGeographicMapCellPosition jm_getGeologicalResource_0))
                (when (>= (JR.send _geologicalResource jm_getTotal_0) 1)
                    (begin
                    (set! _outOfResources #f)
                    (set! _maxResourceLoad (JR.castIntegral 'INT (JR.send _unitLayer jm_getMaxResourceLoad_0)))
                    (JR.send _geologicalResource jm_remove_1 _maxResourceLoad)
                    (JR.send _unitLayer jm_setLoad_1 _maxResourceLoad)))) (jloop)))))
            (set! _waypointInfoHudPaintable (JR.send (JR.get-field f_ownerLayer this) jm_getHudPaintable_0))
            (when (eq? (JR.get-field f_ownerLayer this) (JR.send _waypointInfoHudPaintable jm_getRtsLayer_0))
                (begin
                (JR.send _waypointInfoHudPaintable jm_updateSelectionInfo_0)))
            (when (not _outOfResources)
                (begin
                (set! _unitWaypointBehavior (JR.send _unitLayer jm_getWaypointBehavior_0))
                (set! _rtsLayer JR.null)
                (let/ec jbreak (let jloop () (when (> (JR.send (JR.send this jm_getConnectedWaypointList_0) jm_size_0) 0)
                        (let/ec jcontinue
                    (set! _rtsLayer (JR.send (JR.send this jm_getConnectedWaypointList_0) jm_get_1 0))
                    (if (JR.send _rtsLayer jm_isDestroyed_0)
                        (begin
                        (JR.send (JR.send this jm_getConnectedWaypointList_0) jm_remove_1 _rtsLayer))
                        (begin
                        (JR.send _unitWaypointBehavior jm_insertWaypoint_2 0 _rtsLayer)
                        (jbreak (void))))) (jloop))))))))))) (super jm_visit_1 _unitLayer)))
    (define/override (jm_getType_0)
    (let ()
      (let/ec jreturn
        (jreturn 2))))))
(define (WorkWaypoint.jclassValue) WorkWaypoint%)
(JR.registerType "WorkWaypoint" WorkWaypoint%)

(JR.registerClass! WorkWaypoint% Waypoint% #f)

(define WorkWaypoint.jcell_ID 'jnone)
(define (WorkWaypoint.jstatic_ID)
  (JR.clinitChain Waypoint%)
  (when (eq? WorkWaypoint.jcell_ID 'jnone) (set! WorkWaypoint.jcell_ID (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 25)))
  WorkWaypoint.jcell_ID)
(define (WorkWaypoint.jsetstatic_ID value)
  (JR.clinitChain Waypoint%) (set! WorkWaypoint.jcell_ID value))

(define (WorkWaypoint.jinit_1 this _ownerLayer)
  (Waypoint.jinit_2 this _ownerLayer (WorkSound.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (WorkWaypoint.jnew_1 _ownerLayer)
  (JR.clinitChain Waypoint%)
  (define this (new WorkWaypoint% [jclass "WorkWaypoint"]))
  (WorkWaypoint.jinit_1 this _ownerLayer)
  this)



