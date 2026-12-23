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
  "./WaypointLogHelper.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./WaypointLogHelper.rkt"))

(define WaypointSelectedLogHelper%
  (class WaypointLogHelper%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.waypoint.WaypointSelectedLogHelper")
    (field [f_logUtil JR.null])
    (field [f_commonSeps JR.null])
    (field [f_stringUtil JR.null])
    (define/override (jm_onWaypointEvent_2 _associatedAdvancedRTSGameLayer _advancedRTSGameLayer)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.send _associatedAdvancedRTSGameLayer jm_getName_0))
        (JR.send _stringBuffer jm_append_1 " onWaypointEvent: ")
        (JR.send _stringBuffer jm_append_1 (JR.send _advancedRTSGameLayer jm_getName_0))
        (when (not (JR.null? (JR.send _advancedRTSGameLayer jm_getParentLayer_0)))
            (begin
            (JR.send _stringBuffer jm_append_1 " With Parent: ")
            (JR.send _stringBuffer jm_append_1 (JR.send (JR.send _advancedRTSGameLayer jm_getParentLayer_0) jm_getName_0))))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "onWaypointEvent"))))
    (define/override (jm_addWaypointFromBuilding_2 _associatedAdvancedRTSGameLayer _advancedRTSGameLayer)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.send _associatedAdvancedRTSGameLayer jm_getName_0))
        (JR.send _stringBuffer jm_append_1 " Adding Waypoint: ")
        (JR.send _stringBuffer jm_append_1 (JR.send _advancedRTSGameLayer jm_getName_0))
        (when (not (JR.null? (JR.send _advancedRTSGameLayer jm_getParentLayer_0)))
            (begin
            (JR.send _stringBuffer jm_append_1 " With Parent: ")
            (JR.send _stringBuffer jm_append_1 (JR.send (JR.send _advancedRTSGameLayer jm_getParentLayer_0) jm_getName_0))))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "selected: onWaypointEvent"))))
    (define/override (jm_addWaypointFromBuildingList_3 _associatedAdvancedRTSGameLayer _advancedRTSGameLayer _list)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.send _associatedAdvancedRTSGameLayer jm_getName_0))
        (JR.send _stringBuffer jm_append_1 " Waypoints: ")
        (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_stringUtil this) jm_toString_1 _list))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "selected: onWaypointEvent"))))
    (define/override (jm_insertWaypoint_4 _associatedAdvancedRTSGameLayer _index _rtsLayer _waypointName)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.send _associatedAdvancedRTSGameLayer jm_getName_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE (JR.get-field f_commonSeps this)))
        (JR.send _stringBuffer jm_append_1 _waypointName)
        (JR.send _stringBuffer jm_append_1 " Insert: ")
        (JR.send _stringBuffer jm_append_1 (JR.send _rtsLayer jm_getName_0))
        (JR.send _stringBuffer jm_append_1 " for Waypoint: ")
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "selected: insertWaypoint"))))
    (define/override (jm_insertWaypointList_5 _associatedAdvancedRTSGameLayer _index _rtsLayer _waypointName _list)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.send _associatedAdvancedRTSGameLayer jm_getName_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE (JR.get-field f_commonSeps this)))
        (JR.send _stringBuffer jm_append_1 _waypointName)
        (JR.send _stringBuffer jm_append_1 " Insert: ")
        (JR.send _stringBuffer jm_append_1 (JR.send _rtsLayer jm_getName_0))
        (JR.send _stringBuffer jm_append_1 " Waypoints: ")
        (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_stringUtil this) jm_toString_1 _list))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "selected: insertWaypoint"))))
    (define/override (jm_setRandomGeographicMapCellHistoryList_2 _associatedAdvancedRTSGameLayer _pathsList)
    (let ([_size JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _size (JR.send _pathsList jm_size_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.send _associatedAdvancedRTSGameLayer jm_getName_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPACE (JR.get-field f_commonSeps this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_START (CommonLabels.jm_getInstance_0)))
        (JR.send _stringBuffer jm_appendint_1 _size)
        (JR.send _stringBuffer jm_append_1 " -> ")
        (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_stringUtil this) jm_toString_1 _pathsList))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "selected: setRandomGeographicMapCellHistory"))))
    (define/override (jm_moveAwayFromBuilding_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _associatedAdvancedRTSGameLayer jm_getName_0)) jm_append_1 " Trying to move away from building") jm_toString_0) this "selected: moveAwayFromBuilding"))))
    (define/override (jm_needToMove_2 _associatedAdvancedRTSGameLayer _unitWaypointBehavior)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _associatedAdvancedRTSGameLayer jm_getName_0)) jm_append_1 (JR.send _unitWaypointBehavior jm_getMovementLogicAsString_0)) jm_toString_0) this "needToMove"))))
    (define/override (jm_setRandomGeographicMapCellHistory_1 _associatedAdvancedRTSGameLayer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _associatedAdvancedRTSGameLayer jm_getName_0)) jm_append_1 " pathsList is null") jm_toString_0) this "setRandomGeographicMapCellHistory"))))
    (define/override (jm_setCurrentPathGeographicMapCellPosition_3 _associatedAdvancedRTSGameLayer _existingCurrentPathGeographicMapCellPosition _currentPathGeographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (when (JR.null? _existingCurrentPathGeographicMapCellPosition)
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _associatedAdvancedRTSGameLayer jm_getName_0)) jm_append_1 " currentPathGeographicMapCellPosition: ") jm_append_1 (JR.send (JR.get-field f_stringUtil this) jm_toString_1 _currentPathGeographicMapCellPosition)) jm_toString_0) this "setCurrentPathGeographicMapCellPosition"))))))
    (define/override (jm_setNextUnvisitedPathGeographicMapCellPosition_3 _associatedAdvancedRTSGameLayer _existingNextUnvisitedPathGeographicMapCellPosition _nextUnvisitedPathGeographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (when (not (eq? _existingNextUnvisitedPathGeographicMapCellPosition _nextUnvisitedPathGeographicMapCellPosition))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send _associatedAdvancedRTSGameLayer jm_getName_0)) jm_append_1 " nextUnvisitedPathGeographicMapCellPosition: ") jm_append_1 (JR.send (JR.get-field f_stringUtil this) jm_toString_1 _nextUnvisitedPathGeographicMapCellPosition)) jm_toString_0) this "setNextUnvisitedPathGeographicMapCellPosition"))))))))
(define (WaypointSelectedLogHelper.jclassValue) WaypointSelectedLogHelper%)
(JR.registerType "WaypointSelectedLogHelper" WaypointSelectedLogHelper%)

(JR.registerClass! WaypointSelectedLogHelper% WaypointLogHelper% #f)

(define WaypointSelectedLogHelper.jcell_instanceC 'jnone)
(define (WaypointSelectedLogHelper.jstatic_instanceC)
  (JR.clinitChain WaypointLogHelper%)
  (when (eq? WaypointSelectedLogHelper.jcell_instanceC 'jnone) (set! WaypointSelectedLogHelper.jcell_instanceC (WaypointSelectedLogHelper.jnew_0)))
  WaypointSelectedLogHelper.jcell_instanceC)
(define (WaypointSelectedLogHelper.jsetstatic_instanceC value)
  (JR.clinitChain WaypointLogHelper%) (set! WaypointSelectedLogHelper.jcell_instanceC value))

(define (WaypointSelectedLogHelper.jinit_0 this)
  (WaypointLogHelper.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonSeps this (CommonSeps.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
  (void))
(define (WaypointSelectedLogHelper.jnew_0)
  (JR.clinitChain WaypointLogHelper%)
  (define this (new WaypointSelectedLogHelper% [jclass "WaypointSelectedLogHelper"]))
  (WaypointSelectedLogHelper.jinit_0 this)
  this)

(define (WaypointSelectedLogHelper.jm_getInstance_0)
  (JR.clinitChain WaypointLogHelper%)
    (let ()
      (let/ec jreturn
        (jreturn (WaypointSelectedLogHelper.jstatic_instanceC)))))



