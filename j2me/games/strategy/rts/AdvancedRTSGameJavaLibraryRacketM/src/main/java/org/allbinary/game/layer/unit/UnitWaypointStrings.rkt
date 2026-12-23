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
;; package org.allbinary.game.layer.unit

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(provide (all-defined-out))

(define UnitWaypointStrings%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.unit.UnitWaypointStrings")
    (field [f_PATHING JR.null])
    (field [f_WANDERING JR.null])
    (field [f_THINKING JR.null])
    (field [f_THINKING_ABOUT_TARGET JR.null])
    (field [f_TARGET JR.null])
    (field [f_KILL JR.null])
    (field [f_STOP JR.null])
    (field [f_WAYPOINT_DESTROYED_SHORT JR.null])
    (field [f_WAYPOINT_DESTROYED JR.null])
    (field [f_ALL_VISITED_SHORT JR.null])
    (field [f_ALL_VISITED JR.null])
    (field [f_ALREADY_THERE_SHORT JR.null])
    (field [f_ALREADY_THERE JR.null])
    (field [f_NEXT_PATH_NODE JR.null])
    (field [f__ALL_VISITED_SHORT JR.null])
    (field [f__ALREADY_THERE_SHORT JR.null])
    (field [f_VISITED_MOST_OF_THE_PATH JR.null])
    (field [f_RETURNING_AS_WAYPOINT_PATH_LIST JR.null])))
(define (UnitWaypointStrings.jclassValue) UnitWaypointStrings%)
(JR.registerType "UnitWaypointStrings" UnitWaypointStrings%)

(define UnitWaypointStrings.jcell_instance 'jnone)
(define (UnitWaypointStrings.jstatic_instance)
  (when (eq? UnitWaypointStrings.jcell_instance 'jnone) (set! UnitWaypointStrings.jcell_instance (UnitWaypointStrings.jnew_0)))
  UnitWaypointStrings.jcell_instance)
(define (UnitWaypointStrings.jsetstatic_instance value) (set! UnitWaypointStrings.jcell_instance value))

(define (UnitWaypointStrings.jinit_0 this)
    (set-field! f_PATHING this "Pathing")
    (set-field! f_WANDERING this "Order?")
    (set-field! f_THINKING this "Thinking")
    (set-field! f_THINKING_ABOUT_TARGET this "Hmmm")
    (set-field! f_TARGET this "Target")
    (set-field! f_KILL this "Kill!")
    (set-field! f_STOP this "Stop")
    (set-field! f_WAYPOINT_DESTROYED_SHORT this "Uh Oh")
    (set-field! f_WAYPOINT_DESTROYED this "Waypoint Destroyed")
    (set-field! f_ALL_VISITED_SHORT this "Arrived")
    (set-field! f_ALL_VISITED this "All Visited")
    (set-field! f_ALREADY_THERE_SHORT this "Again?")
    (set-field! f_ALREADY_THERE this "Already There")
    (set-field! f_NEXT_PATH_NODE this (JR.concat (JR.get-field f_NEXT (CommonLabels.jm_getInstance_0)) " Path Node"))
    (set-field! f__ALL_VISITED_SHORT this " Arrived")
    (set-field! f__ALREADY_THERE_SHORT this " Again?")
    (set-field! f_VISITED_MOST_OF_THE_PATH this " visited most of the path")
    (set-field! f_RETURNING_AS_WAYPOINT_PATH_LIST this " returning as waypointPathsList was runningWaypointPathList")
  (void))
(define (UnitWaypointStrings.jnew_0)
  (define this (new UnitWaypointStrings% [jclass "UnitWaypointStrings"]))
  (UnitWaypointStrings.jinit_0 this)
  this)

(define (UnitWaypointStrings.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (UnitWaypointStrings.jstatic_instance)))))



