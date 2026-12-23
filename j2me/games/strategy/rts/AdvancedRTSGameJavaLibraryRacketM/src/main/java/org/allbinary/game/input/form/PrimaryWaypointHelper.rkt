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
(provide (all-defined-out))

(define PrimaryWaypointHelper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.form.PrimaryWaypointHelper")
    (field [f_waypointLayer JR.null])
    (define/public (jm_getWaypointLayer_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_waypointLayer this)))))
    (define/public (jm_setWaypointLayer_1 _waypointLayer)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_waypointLayer this _waypointLayer))))))
(define (PrimaryWaypointHelper.jclassValue) PrimaryWaypointHelper%)
(JR.registerType "PrimaryWaypointHelper" PrimaryWaypointHelper%)

(define PrimaryWaypointHelper.jcell_instance 'jnone)
(define (PrimaryWaypointHelper.jstatic_instance)
  (when (eq? PrimaryWaypointHelper.jcell_instance 'jnone) (set! PrimaryWaypointHelper.jcell_instance (PrimaryWaypointHelper.jnew_0)))
  PrimaryWaypointHelper.jcell_instance)
(define (PrimaryWaypointHelper.jsetstatic_instance value) (set! PrimaryWaypointHelper.jcell_instance value))

(define (PrimaryWaypointHelper.jinit_0 this)
    (set-field! f_waypointLayer this (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER))
    (let ()
      (let/ec jreturn (void))))
(define (PrimaryWaypointHelper.jnew_0)
  (define this (new PrimaryWaypointHelper% [jclass "PrimaryWaypointHelper"]))
  (PrimaryWaypointHelper.jinit_0 this)
  this)

(define (PrimaryWaypointHelper.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (PrimaryWaypointHelper.jstatic_instance)))))



