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

(define WaypointRunnableLogHelper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.waypoint.WaypointRunnableLogHelper")
    (define/public (jm_start_1 _pathFindingLayerInterface)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_end_1 _pathFindingLayerInterface)
    (let ()
      (let/ec jreturn (void))))))
(define (WaypointRunnableLogHelper.jclassValue) WaypointRunnableLogHelper%)
(JR.registerType "WaypointRunnableLogHelper" WaypointRunnableLogHelper%)

(define WaypointRunnableLogHelper.jcell_instance 'jnone)
(define (WaypointRunnableLogHelper.jstatic_instance)
  (when (eq? WaypointRunnableLogHelper.jcell_instance 'jnone) (set! WaypointRunnableLogHelper.jcell_instance (WaypointRunnableLogHelper.jnew_0)))
  WaypointRunnableLogHelper.jcell_instance)
(define (WaypointRunnableLogHelper.jsetstatic_instance value) (set! WaypointRunnableLogHelper.jcell_instance value))

(define (WaypointRunnableLogHelper.jinit_0 this)
  (void))
(define (WaypointRunnableLogHelper.jnew_0)
  (define this (new WaypointRunnableLogHelper% [jclass "WaypointRunnableLogHelper"]))
  (WaypointRunnableLogHelper.jinit_0 this)
  this)

(define (WaypointRunnableLogHelper.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (WaypointRunnableLogHelper.jstatic_instance)))))



