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
;; package org.allbinary.game.layer.unit

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/layer/SteeringVisitor.rkt"
  "../../../../../org/allbinary/game/layer/CollidableRTSBehavior.rkt")
(lazy-require ["../../../../../javax/microedition/lcdui/Canvas.rkt" (Canvas.jstatic_RIGHT)])
(lazy-require ["../../../../../org/allbinary/game/input/event/GameKeyEventFactory.rkt" (GameKeyEventFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/TiledLayerUtil.rkt" (TiledLayerUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/geographic/map/LayerPartialCellPositionsUtil.rkt" (LayerPartialCellPositionsUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/java/bool/BooleanFactory.rkt" (BooleanFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory.rkt" (DropCellPositionHistory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./UnitLayer.rkt" (UnitLayer.jm_getStaticType_0 UnitLayer.jm_getPartialpositionlist_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/layer/CollidableRTSBehavior.rkt"))

(define CollidableUnitBehavior%
  (class CollidableRTSBehavior%
    (super-new)
    (field [f_layerPartialCellPositionsUtil JR.null])
    (field [f_simpleSteeringVisitor JR.null])
    (define/override (jm_collideNone_2 _ownerLayer _collidableInterfaceCompositeInterface)
    (let ([_rtsLayer JR.null])
      (let/ec jreturn
        (send this jm_chase_2 _ownerLayer _collidableInterfaceCompositeInterface)
        (set! _rtsLayer _collidableInterfaceCompositeInterface)
        (when (= (send _rtsLayer jm_getType_0) (UnitLayer.jm_getStaticType_0))
            (begin
            (send this jm_collideUnit_2 _ownerLayer _rtsLayer))))))
    (define/public (jm_steer_2 _ownerLayer _collidableInterfaceCompositeInterface)
    (let ([_ownerUnitLayer JR.null][_unitLayer JR.null][_angleInfo2 JR.null][_angleInfo JR.null][_angle JR.null])
      (let/ec jreturn
        (set! _ownerUnitLayer _ownerLayer)
        (set! _unitLayer _collidableInterfaceCompositeInterface)
        (set! _angleInfo2 (JR.className (send _unitLayer jm_getRotationAnimationInterface_0)))
        (set! _angleInfo (JR.className (send _ownerUnitLayer jm_getRotationAnimationInterface_0)))
        (set! _angle (JR.i32 (- (send _angleInfo jm_getAngle_0) (send _angleInfo2 jm_getAngle_0))))
        (if (or (< _angle 90) (> _angle 270))
            (begin
            (jreturn #t))
            (when (or (>= _angle 90) (<= _angle 270))
            (begin
            (JR.className (send _ownerUnitLayer jm_getGameKeyEventList_0))
            (jreturn #f))))
        (raise (JR.newException "Exception" "Error")))))
    (define/public (jm_chase_2 _ownerLayer _collidableInterfaceCompositeInterface)
    (let ([_rtsLayer JR.null][_ownerUnitLayer JR.null][_list JR.null])
      (let/ec jreturn
        (set! _rtsLayer _collidableInterfaceCompositeInterface)
        (when (= (send _rtsLayer jm_getType_0) (UnitLayer.jm_getStaticType_0))
            (begin
            (when (not (JR.className (send (get-field f_simpleSteeringVisitor this) jm_getList_0)))
                (begin
                (JR.className (send (get-field f_simpleSteeringVisitor this) jm_getList_0))))
            (set! _ownerUnitLayer _ownerLayer)
            (set! _list (JR.className (send _ownerUnitLayer jm_getUnitWaypointBehavior_0)))
            (when (not (send _list jm_contains_1 (get-field f_simpleSteeringVisitor this)))
                (begin
                (send _list jm_add_1 (get-field f_simpleSteeringVisitor this)))))))))
    (define/public (jm_collideUnit_2 _ownerLayer _unitLayer)
    (let ([_ownerUnitLayer JR.null][_partialPositionList JR.null][_geographicMapCompositeInterface JR.null][_geographicMapInterface JR.null][_basicGeographicMap JR.null][_dropCellPositionHistory JR.null][_tiledLayerUtil JR.null][_tiledLayer JR.null][_diff JR.null][_x JR.null][_y JR.null])
      (let/ec jreturn
        (set! _ownerUnitLayer _ownerLayer)
        (set! _partialPositionList (UnitLayer.jm_getPartialpositionlist_0))
        (set! _geographicMapCompositeInterface (get-field f_allBinaryGameLayerManagerP _ownerUnitLayer))
        (set! _geographicMapInterface (vector-ref (send _geographicMapCompositeInterface jm_getGeographicMapInterface_0) 0))
        (set! _basicGeographicMap _geographicMapInterface)
        (set! _dropCellPositionHistory (DropCellPositionHistory.jm_getInstance_0))
        (set! _tiledLayerUtil (TiledLayerUtil.jm_getInstance_0))
        (set! _tiledLayer (send _basicGeographicMap jm_getAllBinaryTiledLayer_0))
        (when (and (< (send _ownerLayer jm_getXP_0) (send _unitLayer jm_getXP_0)) (> (send _ownerLayer jm_getX2_0) (send _unitLayer jm_getXP_0)))
            (begin
            (set! _diff (JR.i32 (+ (send _ownerLayer jm_getWidth_0) 1)))
            (send (get-field f_layerPartialCellPositionsUtil this) jm_getAllDXY_5 _basicGeographicMap _ownerLayer (JR.i32 (- _diff)) 0 _partialPositionList)
            (when (not (send _dropCellPositionHistory jm_anyCellPositionWithDrop_1 _partialPositionList))
                (begin
                (set! _x (JR.i32 (- (send _unitLayer jm_getXP_0) _diff)))
                (set! _y (send _ownerLayer jm_getYP_0))
                (set! _x (send _tiledLayerUtil jm_keepOnMapX_3 _tiledLayer _x (send _ownerLayer jm_getWidth_0)))
                (set! _y (send _tiledLayerUtil jm_keepOnMapY_3 _tiledLayer _y (send _ownerLayer jm_getHeight_0)))
                (send _ownerLayer jm_setPosition_3 _x _y (send _ownerLayer jm_getZP_0))))
            (send (get-field f_layerPartialCellPositionsUtil this) jm_getAllDXY_5 _basicGeographicMap _unitLayer _diff 0 _partialPositionList)
            (when (not (send _dropCellPositionHistory jm_anyCellPositionWithDrop_1 _partialPositionList))
                (begin
                (set! _x (JR.i32 (+ (send _unitLayer jm_getXP_0) _diff)))
                (set! _y (send _unitLayer jm_getYP_0))
                (set! _x (send _tiledLayerUtil jm_keepOnMapX_3 _tiledLayer _x (send _unitLayer jm_getWidth_0)))
                (set! _y (send _tiledLayerUtil jm_keepOnMapY_3 _tiledLayer _y (send _unitLayer jm_getHeight_0)))
                (send _unitLayer jm_setPosition_3 _x _y (send _unitLayer jm_getZP_0))))))
        (when (and (< (send _ownerLayer jm_getYP_0) (send _unitLayer jm_getYP_0)) (> (send _ownerLayer jm_getY2_0) (send _unitLayer jm_getYP_0)))
            (begin
            (set! _diff (JR.i32 (+ (send _ownerLayer jm_getHeight_0) 1)))
            (send (get-field f_layerPartialCellPositionsUtil this) jm_getAllDXY_5 _basicGeographicMap _ownerLayer 0 (JR.i32 (- _diff)) _partialPositionList)
            (when (not (send _dropCellPositionHistory jm_anyCellPositionWithDrop_1 _partialPositionList))
                (begin
                (set! _x (send _ownerLayer jm_getXP_0))
                (set! _y (JR.i32 (- (send _unitLayer jm_getYP_0) _diff)))
                (set! _x (send _tiledLayerUtil jm_keepOnMapX_3 _tiledLayer _x (send _ownerLayer jm_getWidth_0)))
                (set! _y (send _tiledLayerUtil jm_keepOnMapY_3 _tiledLayer _y (send _ownerLayer jm_getHeight_0)))
                (send _ownerLayer jm_setPosition_3 _x _y (send _ownerLayer jm_getZP_0))))
            (send (get-field f_layerPartialCellPositionsUtil this) jm_getAllDXY_5 _basicGeographicMap _unitLayer 0 _diff _partialPositionList)
            (when (not (send _dropCellPositionHistory jm_anyCellPositionWithDrop_1 _partialPositionList))
                (begin
                (set! _x (send _unitLayer jm_getXP_0))
                (set! _y (JR.i32 (+ (send _unitLayer jm_getYP_0) _diff)))
                (set! _x (send _tiledLayerUtil jm_keepOnMapX_3 _tiledLayer _x (send _unitLayer jm_getWidth_0)))
                (set! _y (send _tiledLayerUtil jm_keepOnMapY_3 _tiledLayer _y (send _unitLayer jm_getHeight_0)))
                (send _unitLayer jm_setPosition_3 _x _y (send _unitLayer jm_getZP_0)))))))))))
(define (CollidableUnitBehavior.jclassValue) CollidableUnitBehavior%)

(JR.registerClass! CollidableUnitBehavior% CollidableRTSBehavior% #f)

(define (CollidableUnitBehavior.jinit_1 this _collidable)
  (CollidableRTSBehavior.jinit_1 this _collidable)
    (set-field! f_layerPartialCellPositionsUtil this (LayerPartialCellPositionsUtil.jm_getInstance_0))
    (set-field! f_simpleSteeringVisitor this (CollidableUnitBehavior_SimpleSteeringVisitor.jnew_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (CollidableUnitBehavior.jnew_1 _collidable)
  (JR.clinitChain CollidableRTSBehavior%)
  (define this (new CollidableUnitBehavior% [jclass "CollidableUnitBehavior"]))
  (CollidableUnitBehavior.jinit_1 this _collidable)
  this)

(define CollidableUnitBehavior_SimpleSteeringVisitor%
  (class SteeringVisitor%
    (super-new)
    (define/override (jm_visit_1 _anyType)
    (let ([_logUtil JR.null][_ownerLayer JR.null][_allbinaryLayer JR.null][_clear JR.null][_commonStrings JR.null])
      (let/ec jreturn
            (set! _logUtil (LogUtil.jm_getInstance_0))
            (with-handlers ([(lambda (jerror) #t) (lambda (_e)
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (send _logUtil jm_put_4 (get-field f_EXCEPTION _commonStrings) this "visit" _e)
                (jreturn (get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))])
                (set! _ownerLayer _anyType)
                (when (> (JR.className (send this jm_getList_0)) 0)
                    (begin
                    (set! _allbinaryLayer (JR.className (send this jm_getList_0)))
                    (set! _clear (send this jm_steer_2 _ownerLayer _allbinaryLayer))
                    (when _clear
                        (begin
                        (JR.className (send this jm_getList_0))
                        (jreturn (get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))))
                    (jreturn (get-field f_TRUE (BooleanFactory.jm_getInstance_0)))))
                (jreturn (get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))))))))
(define (CollidableUnitBehavior_SimpleSteeringVisitor.jclassValue) CollidableUnitBehavior_SimpleSteeringVisitor%)

(JR.registerClass! CollidableUnitBehavior_SimpleSteeringVisitor% SteeringVisitor% #f)

(define (CollidableUnitBehavior_SimpleSteeringVisitor.jinit_0 this)
  (SteeringVisitor.jinit_0 this)
  (void))
(define (CollidableUnitBehavior_SimpleSteeringVisitor.jnew_0)
  (JR.clinitChain SteeringVisitor%)
  (define this (new CollidableUnitBehavior_SimpleSteeringVisitor% [jclass "CollidableUnitBehavior_SimpleSteeringVisitor"]))
  (CollidableUnitBehavior_SimpleSteeringVisitor.jinit_0 this)
  this)




