#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2003 AllBinary 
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
  "../../../../org/allbinary/game/tick/TickableInterface.rkt")
(lazy-require ["../../../../org/allbinary/game/layer/waypoint/WaypointBase.rkt" (WaypointBase.jstatic_NULL_WAYPOINT_BASE)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListS.rkt" (BasicArrayListS.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/game/tick/TickableInterface.rkt"))

(define WaypointBehaviorBase%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.WaypointBehaviorBase")
    (field [f_ownedWaypointList JR.null])
    (field [f_waypointOverridesAttacking #f])
    (field [f_waypoint JR.null])
    (field [f_steeringVisitorList JR.null])
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.javaClass this)))))
    (define/public (jm_isRunning_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_processTick_1 _allBinaryLayerManager)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getOwnedWaypointList_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_ownedWaypointList this)))))
    (define/public (jm_getWaypoint_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_waypoint this)))))
    (define/public (jm_setWaypoint_1 _waypoint)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_waypoint this _waypoint))))
    (define/public (jm_getSteeringVisitorList_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_steeringVisitorList this)))))
    (define/public (jm_getMovementLogicAsString_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_isWaypointListEmptyOrOnlyTargets_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_isInSensorRange_2 _layerInterface _targetDistance)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getCurrentTargetLayerInterface_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getCurrentTargetingStateString_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_isTrackingWaypoint_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getCurrentPathGeographicMapCellPosition_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getCurrentGeographicMapCellHistory_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_isWaypointOverridesAttacking_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_waypointOverridesAttacking this)))))
    (define/public (jm_getNextUnvisitedPathGeographicMapCellPosition_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_needToMove_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_setWaypointPathsList_1 _waypointPathsList)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getWaypointPathsList_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_setTarget_1 _layerInterface)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_setTargetWithDistance_2 _layerInterface _anotherTargetDistance)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_clearTarget_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_updatePathOnTargetMove_1 _reason)
    (let ()
      (let/ec jreturn (void))))))
(define (WaypointBehaviorBase.jclassValue) WaypointBehaviorBase%)
(JR.registerType "WaypointBehaviorBase" WaypointBehaviorBase%)

(define (WaypointBehaviorBase.jinit_0 this)
    
    (set-field! f_waypointOverridesAttacking this #t)
    (set-field! f_waypoint this (WaypointBase.jstatic_NULL_WAYPOINT_BASE))
    (set-field! f_steeringVisitorList this (BasicArrayListD.jnew_0))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_ownedWaypointList this (BasicArrayListS.jnew_1 1)))))
(define (WaypointBehaviorBase.jnew_0)
  (define this (new WaypointBehaviorBase% [jclass "WaypointBehaviorBase"]))
  (WaypointBehaviorBase.jinit_0 this)
  this)



