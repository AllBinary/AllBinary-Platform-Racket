#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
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
;; package org.allbinary.media.graphics.geography.map.event

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../org/allbinary/graphics/CellPositionFactory.rkt" (CellPositionFactory.jm_getInstance_0)])
(lazy-require ["./GeographicMapCellPositionEvent.rkt" (GeographicMapCellPositionEvent.jnew_2)])
(lazy-require ["./GeographicMapCellPositionEventHandler.rkt" (GeographicMapCellPositionEventHandler.jm_getInstance_0)])
(provide (all-defined-out))

(define GeographicMapCellPositionEventUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventUtil")
    (field [f_geographicMapCellPositionEvent JR.null])
    (field [f_geographicMapCellPositionEventHandler JR.null])
    (define/public (jm_update_1 _geographicMapCellPositionTracking)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_geographicMapCellPositionEvent this) jm_setGeographicMapCellPosition_1 (JR.send _geographicMapCellPositionTracking jm_getCurrentGeographicMapCellPosition_0))
        (JR.send (JR.get-field f_geographicMapCellPositionEventHandler this) jm_fireEvent_1 (JR.get-field f_geographicMapCellPositionEvent this)))))
    (define/public (jm_remove_1 _geographicMapCellPositionTracking)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_geographicMapCellPositionEvent this) jm_setGeographicMapCellPosition_1 (JR.send _geographicMapCellPositionTracking jm_getCurrentGeographicMapCellPosition_0))
        (JR.send (JR.get-field f_geographicMapCellPositionEventHandler this) jm_fireRemoveEvent_1 (JR.get-field f_geographicMapCellPositionEvent this)))))))
(define (GeographicMapCellPositionEventUtil.jclassValue) GeographicMapCellPositionEventUtil%)
(JR.registerType "GeographicMapCellPositionEventUtil" GeographicMapCellPositionEventUtil%)

(define (GeographicMapCellPositionEventUtil.jinit_1 this _anyType)
    
    (set-field! f_geographicMapCellPositionEventHandler this (GeographicMapCellPositionEventHandler.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_geographicMapCellPositionEvent this (GeographicMapCellPositionEvent.jnew_2 _anyType (JR.get-field f_NONE (CellPositionFactory.jm_getInstance_0)))))))
(define (GeographicMapCellPositionEventUtil.jnew_1 _anyType)
  (define this (new GeographicMapCellPositionEventUtil% [jclass "GeographicMapCellPositionEventUtil"]))
  (GeographicMapCellPositionEventUtil.jinit_1 this _anyType)
  this)



