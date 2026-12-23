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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./GeographicMapCellPositionAreaInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./GeographicMapCellPositionAreaInterface.rkt"))

(define GeographicMapCellPositionAreaBase%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GeographicMapCellPositionAreaBase")
    (define/public (jm_getNextSurroundingGeographicMapCellPosition_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getOccupyingGeographicMapCellPositionList_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getSurroundingGeographicMapCellPositionList_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_update_1 _geographicMapInterface)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (GeographicMapCellPositionAreaBase.jclassValue) GeographicMapCellPositionAreaBase%)
(JR.registerType "GeographicMapCellPositionAreaBase" GeographicMapCellPositionAreaBase%)

(define GeographicMapCellPositionAreaBase.jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE 'jnone)
(define (GeographicMapCellPositionAreaBase.jstatic_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE)
  (when (eq? GeographicMapCellPositionAreaBase.jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE 'jnone) (set! GeographicMapCellPositionAreaBase.jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE (GeographicMapCellPositionAreaBase.jnew_0)))
  GeographicMapCellPositionAreaBase.jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE)
(define (GeographicMapCellPositionAreaBase.jsetstatic_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE value) (set! GeographicMapCellPositionAreaBase.jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE value))

(define (GeographicMapCellPositionAreaBase.jinit_0 this)
  (void))
(define (GeographicMapCellPositionAreaBase.jnew_0)
  (define this (new GeographicMapCellPositionAreaBase% [jclass "GeographicMapCellPositionAreaBase"]))
  (GeographicMapCellPositionAreaBase.jinit_0 this)
  this)



