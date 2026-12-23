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
;; package org.allbinary.game.input.form

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/game/layer/NullPathFindingLayer.rkt" (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER)])
(lazy-require ["../../../../../org/allbinary/game/layer/RTSLayerEvent.rkt" (RTSLayerEvent.jnew_1)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["./PrimaryWaypointHelper.rkt" (PrimaryWaypointHelper.jm_getInstance_0)])
(provide (all-defined-out))

(define AssignWaypointsUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.form.AssignWaypointsUtil")
    (field [f_logUtil JR.null])
    (field [f_WAYPOINT_EVENT JR.null])
    (define/public (jm_set_2 _unitLayer _ownerAdvancedRTSGameLayer)
    (let ([_list JR.null][_unitWaypointBehavior JR.null][_ownedWaypointLayer JR.null][_index JR.null][_waypointLayer JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this "set" _e)))])
            (set! _list (JR.send (JR.send _ownerAdvancedRTSGameLayer jm_getWaypointBehavior_0) jm_getOwnedWaypointList_0))
            (set! _unitWaypointBehavior (JR.send _unitLayer jm_getWaypointBehavior_0))
            (begin
                (set! _index (JR.i32 (- (JR.send _list jm_size_0) 1)))
                (let/ec jbreak (let jloop () (when (>= _index 0)
                    (let/ec jcontinue
                (set! _ownedWaypointLayer (JR.send _list jm_get_1 _index))
                (JR.send (JR.get-field f_WAYPOINT_EVENT this) jm_setRtsLayer_1 _ownedWaypointLayer)
                (JR.send _unitWaypointBehavior jm_onWaypointEvent_1 (JR.get-field f_WAYPOINT_EVENT this)))
                    (set! _index (JR.i32 (- _index 1))) (jloop)))))
            (set! _waypointLayer (JR.send (PrimaryWaypointHelper.jm_getInstance_0) jm_getWaypointLayer_0))
            (when (not (eq? _waypointLayer (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER)))
                (begin
                (JR.send (JR.get-field f_WAYPOINT_EVENT this) jm_setRtsLayer_1 _waypointLayer)
                (JR.send _unitWaypointBehavior jm_onWaypointEvent_1 (JR.get-field f_WAYPOINT_EVENT this))))))))))
(define (AssignWaypointsUtil.jclassValue) AssignWaypointsUtil%)
(JR.registerType "AssignWaypointsUtil" AssignWaypointsUtil%)

(define AssignWaypointsUtil.jcell_instance 'jnone)
(define (AssignWaypointsUtil.jstatic_instance)
  (when (eq? AssignWaypointsUtil.jcell_instance 'jnone) (set! AssignWaypointsUtil.jcell_instance (AssignWaypointsUtil.jnew_0)))
  AssignWaypointsUtil.jcell_instance)
(define (AssignWaypointsUtil.jsetstatic_instance value) (set! AssignWaypointsUtil.jcell_instance value))

(define (AssignWaypointsUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_WAYPOINT_EVENT this (RTSLayerEvent.jnew_1 (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER)))
  (void))
(define (AssignWaypointsUtil.jnew_0)
  (define this (new AssignWaypointsUtil% [jclass "AssignWaypointsUtil"]))
  (AssignWaypointsUtil.jinit_0 this)
  this)

(define (AssignWaypointsUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AssignWaypointsUtil.jstatic_instance)))))



