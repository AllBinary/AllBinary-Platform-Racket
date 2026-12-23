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
  "../../../../allbinary_java.rkt"
  "./GeographicMapCellPositionAreaBase.rkt")
(lazy-require ["../../../../org/allbinary/util/CircularIndexUtil.rkt" (CircularIndexUtil.jm_createInstance_1)])
(lazy-require ["../../../../org/allbinary/game/layer/geographic/map/LayerCoveringCellPositionsUtil.rkt" (LayerCoveringCellPositionsUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/graphics/geography/map/CellPositionsUtil.rkt" (CellPositionsUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListS.rkt" (BasicArrayListS.jnew_1)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListUtil.rkt" (BasicArrayListUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./GeographicMapCellPositionAreaBase.rkt"))

(define GeographicMapCellPositionArea%
  (class GeographicMapCellPositionAreaBase%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GeographicMapCellPositionArea")
    (field [f_cellPositionsUtil JR.null])
    (field [f_layerCoveringCellPositionsUtil JR.null])
    (field [f_reusableOccupyingGeographicMapCellPositionList JR.null])
    (field [f_reusableSurroundingGeographicMapCellPositionList JR.null])
    (field [f_surroundingCircularIndexUtil JR.null])
    (field [f_layerInterface JR.null])
    (field [f_LIST JR.null])
    (field [f_occupyingGeographicMapCellPositionList JR.null])
    (field [f_surroundingGeographicMapCellPositionList JR.null])
    (define/override (jm_update_1 _geographicMapInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_occupyingGeographicMapCellPositionList this (JR.send (JR.get-field f_layerCoveringCellPositionsUtil this) jm_getAllXY_5 _geographicMapInterface (JR.get-field f_layerInterface this) (JR.send (JR.get-field f_layerInterface this) jm_getXP_0) (JR.send (JR.get-field f_layerInterface this) jm_getYP_0) (JR.get-field f_reusableOccupyingGeographicMapCellPositionList this)))
        (JR.set-field! f_surroundingGeographicMapCellPositionList this (JR.send (JR.get-field f_cellPositionsUtil this) jm_getAllSurrounding_3 _geographicMapInterface (JR.get-field f_occupyingGeographicMapCellPositionList this) (JR.get-field f_reusableSurroundingGeographicMapCellPositionList this)))
        (JR.send (JR.get-field f_surroundingCircularIndexUtil this) jm_setSize_1 (JR.send (JR.get-field f_surroundingGeographicMapCellPositionList this) jm_size_0)))))
    (define/override (jm_getOccupyingGeographicMapCellPositionList_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_occupyingGeographicMapCellPositionList this)))))
    (define/override (jm_getSurroundingGeographicMapCellPositionList_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_surroundingGeographicMapCellPositionList this)))))
    (define/override (jm_getNextSurroundingGeographicMapCellPosition_0)
    (let ([_geographicMapCellPosition JR.null])
      (let/ec jreturn
        (set! _geographicMapCellPosition (JR.send (JR.get-field f_surroundingGeographicMapCellPositionList this) jm_get_1 (JR.send (JR.get-field f_surroundingCircularIndexUtil this) jm_getIndex_0)))
        (JR.send (JR.get-field f_surroundingCircularIndexUtil this) jm_next_0)
        (jreturn _geographicMapCellPosition))))))
(define (GeographicMapCellPositionArea.jclassValue) GeographicMapCellPositionArea%)
(JR.registerType "GeographicMapCellPositionArea" GeographicMapCellPositionArea%)

(JR.registerClass! GeographicMapCellPositionArea% GeographicMapCellPositionAreaBase% #f)

(define (GeographicMapCellPositionArea.jinit_1 this _layerInterface)
  (GeographicMapCellPositionAreaBase.jinit_0 this)
    (set-field! f_cellPositionsUtil this (CellPositionsUtil.jm_getInstance_0))
    (set-field! f_layerCoveringCellPositionsUtil this (LayerCoveringCellPositionsUtil.jm_getInstance_0))
    (set-field! f_reusableOccupyingGeographicMapCellPositionList this (BasicArrayListS.jnew_1 4))
    (set-field! f_reusableSurroundingGeographicMapCellPositionList this (BasicArrayListS.jnew_1 12))
    (set-field! f_surroundingCircularIndexUtil this (CircularIndexUtil.jm_createInstance_1 0))
    
    (set-field! f_LIST this (JR.send (BasicArrayListUtil.jm_getInstance_0) jm_getImmutableInstance_0))
    (set-field! f_occupyingGeographicMapCellPositionList this (JR.get-field f_LIST this))
    (set-field! f_surroundingGeographicMapCellPositionList this (JR.get-field f_LIST this))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_layerInterface this _layerInterface))))
(define (GeographicMapCellPositionArea.jnew_1 _layerInterface)
  (JR.clinitChain GeographicMapCellPositionAreaBase%)
  (define this (new GeographicMapCellPositionArea% [jclass "GeographicMapCellPositionArea"]))
  (GeographicMapCellPositionArea.jinit_1 this _layerInterface)
  this)



