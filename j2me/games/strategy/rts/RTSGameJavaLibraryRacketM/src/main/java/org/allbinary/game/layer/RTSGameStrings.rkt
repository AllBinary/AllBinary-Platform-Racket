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
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define RTSGameStrings%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.RTSGameStrings")
    (field [f_DRAG_TO_SPOT JR.null])
    (field [f_NOT_YOURS JR.null])
    (field [f_NEW_UNIT JR.null])
    (field [f_NEW_WAYPOINT JR.null])
    (field [f_BUILDING JR.null])
    (field [f_UPGRADE JR.null])
    (field [f_DOWNGRADE JR.null])
    (field [f_NO_MONEY JR.null])
    (field [f_SPOT_TAKEN JR.null])
    (field [f_BUILDING_COLLISION JR.null])
    (field [f_STRUCTURE_TO_CLOSE JR.null])
    (field [f_MAP_EDGE JR.null])
    (field [f_ROAD_COLLISION JR.null])
    (field [f_SELECT_BUILD_SPOT JR.null])
    (field [f_BUILD_ON_PATH JR.null])
    (field [f_DRAGGABLE JR.null])))
(define (RTSGameStrings.jclassValue) RTSGameStrings%)
(JR.registerType "RTSGameStrings" RTSGameStrings%)

(define RTSGameStrings.jcell_instance 'jnone)
(define (RTSGameStrings.jstatic_instance)
  (when (eq? RTSGameStrings.jcell_instance 'jnone) (set! RTSGameStrings.jcell_instance (RTSGameStrings.jnew_0)))
  RTSGameStrings.jcell_instance)
(define (RTSGameStrings.jsetstatic_instance value) (set! RTSGameStrings.jcell_instance value))

(define (RTSGameStrings.jinit_0 this)
    (set-field! f_DRAG_TO_SPOT this "Please Drag")
    (set-field! f_NOT_YOURS this "Not Yours")
    (set-field! f_NEW_UNIT this "New Unit")
    (set-field! f_NEW_WAYPOINT this "New Waypoint")
    (set-field! f_BUILDING this "Building")
    (set-field! f_UPGRADE this "Upgrading")
    (set-field! f_DOWNGRADE this "Downgrading")
    (set-field! f_NO_MONEY this "Not Enough Money")
    (set-field! f_SPOT_TAKEN this "Spot Taken")
    (set-field! f_BUILDING_COLLISION this "Building Collision")
    (set-field! f_STRUCTURE_TO_CLOSE this "Building To Close")
    (set-field! f_MAP_EDGE this "Map Edge")
    (set-field! f_ROAD_COLLISION this "Road Collision")
    (set-field! f_SELECT_BUILD_SPOT this "Select Build Spot")
    (set-field! f_BUILD_ON_PATH this "Not On Path")
    (set-field! f_DRAGGABLE this "Draggable")
  (void))
(define (RTSGameStrings.jnew_0)
  (define this (new RTSGameStrings% [jclass "RTSGameStrings"]))
  (RTSGameStrings.jinit_0 this)
  this)

(define (RTSGameStrings.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (RTSGameStrings.jstatic_instance)))))



