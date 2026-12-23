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
  "../../../../../allbinary_java.rkt")
(lazy-require ["./WaypointInfoHudPaintable.rkt" (WaypointInfoHudPaintable.jnew_0)])
(provide (all-defined-out))

(define WaypointInfoHudPaintableSingleton%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.waypoint.WaypointInfoHudPaintableSingleton")))
(define (WaypointInfoHudPaintableSingleton.jclassValue) WaypointInfoHudPaintableSingleton%)
(JR.registerType "WaypointInfoHudPaintableSingleton" WaypointInfoHudPaintableSingleton%)

(define WaypointInfoHudPaintableSingleton.jcell_instance 'jnone)
(define (WaypointInfoHudPaintableSingleton.jstatic_instance)
  (when (eq? WaypointInfoHudPaintableSingleton.jcell_instance 'jnone) (set! WaypointInfoHudPaintableSingleton.jcell_instance (WaypointInfoHudPaintable.jnew_0)))
  WaypointInfoHudPaintableSingleton.jcell_instance)
(define (WaypointInfoHudPaintableSingleton.jsetstatic_instance value) (set! WaypointInfoHudPaintableSingleton.jcell_instance value))

(define (WaypointInfoHudPaintableSingleton.jinit_0 this)
  (void))
(define (WaypointInfoHudPaintableSingleton.jnew_0)
  (define this (new WaypointInfoHudPaintableSingleton% [jclass "WaypointInfoHudPaintableSingleton"]))
  (WaypointInfoHudPaintableSingleton.jinit_0 this)
  this)

(define (WaypointInfoHudPaintableSingleton.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (WaypointInfoHudPaintableSingleton.jstatic_instance)))))



