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
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/logic/util/event/EventListenerInterface.rkt")
(lazy-require ["../../../../../org/allbinary/game/layer/AllBinaryGameLayerManager.rkt" (AllBinaryGameLayerManager.jm_getNullInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/ForcedLogUtil.rkt" (ForcedLogUtil.jm_log_2)])
(lazy-require ["../../../../../org/allbinary/logic/util/event/EventStrings.rkt" (EventStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/audio/NoSound.rkt" (NoSound.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/logic/util/event/EventListenerInterface.rkt"))

(define WaypointBase%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.waypoint.WaypointBase")
    (field [f_connectedWaypointList JR.null])
    (field [f_sound JR.null])
    (field [f_allBinaryGameLayerManagerP JR.null])
    (define/public (jm_getSound_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_sound this)))))
    (define/public (jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_allBinaryGameLayerManagerP this _allBinaryGameLayerManager))))
    (define/public (jm_getConnectedWaypointList_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_connectedWaypointList this)))))
    (define/public (jm_onEvent_1 _eventObject)
    (let ()
      (let/ec jreturn
        (ForcedLogUtil.jm_log_2 (JR.get-field f_PERFORMANCE_MESSAGE (EventStrings.jm_getInstance_0)) this))))
    (define/public (jm_getPathFindingInfo_1 _geographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getPathsList_3 _geographicMapCellPosition _pathFindingInfo _multipassState)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getPathsListRunnable_1 _geographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getPathsListFromCacheOnly_1 _geographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_visit_1 _unitLayer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getType_0)
    (let ()
      (let/ec jreturn
        (jreturn 0))))))
(define (WaypointBase.jclassValue) WaypointBase%)
(JR.registerType "WaypointBase" WaypointBase%)

(define WaypointBase.jcell_NULL_WAYPOINT_BASE 'jnone)
(define (WaypointBase.jstatic_NULL_WAYPOINT_BASE)
  (when (eq? WaypointBase.jcell_NULL_WAYPOINT_BASE 'jnone) (set! WaypointBase.jcell_NULL_WAYPOINT_BASE (WaypointBase.jnew_1 (NoSound.jm_getInstance_0))))
  WaypointBase.jcell_NULL_WAYPOINT_BASE)
(define (WaypointBase.jsetstatic_NULL_WAYPOINT_BASE value) (set! WaypointBase.jcell_NULL_WAYPOINT_BASE value))

(define (WaypointBase.jinit_1 this _sound)
    (set-field! f_connectedWaypointList this (BasicArrayListD.jnew_0))
    
    (set-field! f_allBinaryGameLayerManagerP this (AllBinaryGameLayerManager.jm_getNullInstance_0))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_sound this _sound))))
(define (WaypointBase.jnew_1 _sound)
  (define this (new WaypointBase% [jclass "WaypointBase"]))
  (WaypointBase.jinit_1 this _sound)
  this)



