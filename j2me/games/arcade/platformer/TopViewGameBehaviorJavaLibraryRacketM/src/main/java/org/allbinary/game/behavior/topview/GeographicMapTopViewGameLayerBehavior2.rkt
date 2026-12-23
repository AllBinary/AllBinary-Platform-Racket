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
;; package org.allbinary.game.behavior.topview

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./GeographicMapTopViewLayerBehavior.rkt")
(lazy-require ["../../../../../org/allbinary/media/graphics/geography/map/MultiGeographicMapBehavior.rkt" (MultiGeographicMapBehavior.jnew_0)])
(lazy-require ["../../../../../org/allbinary/game/physics/acceleration/GravityUtil.rkt" (GravityUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.rkt" (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)])
(provide (all-defined-out))
(provide (all-from-out "./GeographicMapTopViewLayerBehavior.rkt"))

(define GeographicMapTopViewGameLayerBehavior2%
  (class GeographicMapTopViewLayerBehavior%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.behavior.topview.GeographicMapTopViewGameLayerBehavior2")
    (field [f_gravityUtil JR.null])
    (field [f_geographicMapBehavior JR.null])
    (field [f_autoStepBlocks #f])
    (field [f_offsetY 0])
    (field [f_previousGeographicMapCellPosition JR.null])
    (define/override (jm_gravity_4 _velocityProperties _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition)
    (let ([_hasSolidBlock JR.null])
      (let/ec jreturn
        (when (not (eq? _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (begin
            (JR.send (JR.get-field f_geographicMapBehavior this) jm_getCellTypeAt_3 _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition)
            (set! _hasSolidBlock (JR.send this jm_hasSolidBlock_2 _geographicMapInterfaceArray _geographicMapCellTypeArray))
            (if (not _hasSolidBlock)
                (begin
                (JR.send (JR.get-field f_gravityUtil this) jm_process_2 _velocityProperties (JR.get-field f_GAME_GRAVITY_VELOCITY (JR.get-field f_gravityUtil this)))
                (JR.send _velocityProperties jm_limitXYToForwardAndReverseMaxVelocity_0)
                (JR.send this jm_gravity_0))
                (begin
                (void))))))))
    (define/public (jm_getPositionTopLeft_4 _geographicMapInterfaceArray _layer _x _y)
    (let ([_xCellPosition JR.null][_yCellPosition JR.null])
      (let/ec jreturn
        (set! _xCellPosition (JR.i32 (+ (JR.send _layer jm_getXP_0) (JR.i32 (- _x)))))
        (set! _yCellPosition (JR.i32 (+ (JR.send _layer jm_getYP_0) (JR.i32 (- _y)))))
        (jreturn (JR.send (vector-ref _geographicMapInterfaceArray 0) jm_getCellPositionAtXYNoThrow_2 _xCellPosition _yCellPosition)))))
    (define/public (jm_getPositionTopRight_4 _geographicMapInterfaceArray _layer _x _y)
    (let ([_xCellPosition JR.null][_yCellPosition JR.null])
      (let/ec jreturn
        (set! _xCellPosition (JR.i32 (+ (JR.i32 (+ (JR.send _layer jm_getXP_0) (JR.i32 (- _x)))) (JR.send _layer jm_getWidth_0))))
        (set! _yCellPosition (JR.i32 (+ (JR.send _layer jm_getYP_0) (JR.i32 (- _y)))))
        (jreturn (JR.send (vector-ref _geographicMapInterfaceArray 0) jm_getCellPositionAtXYNoThrow_2 _xCellPosition _yCellPosition)))))
    (define/public (jm_getPositionBottomLeft_4 _geographicMapInterfaceArray _layer _x _y)
    (let ([_xCellPosition JR.null][_yCellPosition JR.null])
      (let/ec jreturn
        (set! _xCellPosition (JR.i32 (+ (JR.send _layer jm_getXP_0) (JR.i32 (- _x)))))
        (set! _yCellPosition (JR.i32 (+ (JR.i32 (+ (JR.send _layer jm_getYP_0) (JR.i32 (- _y)))) (JR.send _layer jm_getHeight_0))))
        (jreturn (JR.send (vector-ref _geographicMapInterfaceArray 0) jm_getCellPositionAtXYNoThrow_2 _xCellPosition _yCellPosition)))))
    (define/public (jm_getPositionBottomRight_4 _geographicMapInterfaceArray _layer _x _y)
    (let ([_xCellPosition JR.null][_yCellPosition JR.null])
      (let/ec jreturn
        (set! _xCellPosition (JR.i32 (+ (JR.i32 (+ (JR.send _layer jm_getXP_0) (JR.i32 (- _x)))) (JR.send _layer jm_getWidth_0))))
        (set! _yCellPosition (JR.i32 (+ (JR.i32 (+ (JR.send _layer jm_getYP_0) (JR.i32 (- _y)))) (JR.send _layer jm_getHeight_0))))
        (jreturn (JR.send (vector-ref _geographicMapInterfaceArray 0) jm_getCellPositionAtXYNoThrow_2 _xCellPosition _yCellPosition)))))
    (define/public (jm_getLeftPosition_2 _geographicMapInterfaceArray _layer)
    (let ([_xCellPosition JR.null][_yCellPosition JR.null])
      (let/ec jreturn
        (set! _xCellPosition (JR.send _layer jm_getXP_0))
        (set! _yCellPosition (JR.i32 (+ (JR.send _layer jm_getYP_0) (JR.send _layer jm_getHeight_0))))
        (jreturn (JR.send (vector-ref _geographicMapInterfaceArray 0) jm_getCellPositionAtXYNoThrow_2 _xCellPosition _yCellPosition)))))
    (define/public (jm_getRightPosition_2 _geographicMapInterfaceArray _layer)
    (let ([_xCellPosition JR.null][_yCellPosition JR.null])
      (let/ec jreturn
        (set! _xCellPosition (JR.i32 (+ (JR.send _layer jm_getXP_0) (JR.send _layer jm_getWidth_0))))
        (set! _yCellPosition (JR.i32 (+ (JR.send _layer jm_getYP_0) (JR.send _layer jm_getHeight_0))))
        (jreturn (JR.send (vector-ref _geographicMapInterfaceArray 0) jm_getCellPositionAtXYNoThrow_2 _xCellPosition _yCellPosition)))))
    (define/override (jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6 _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer _x _y)
    (let ([_geographicMapCellPosition JR.null][_topLeftGeographicMapCellPosition JR.null][_topRightGeographicMapCellPosition JR.null][_bottomLeftGeographicMapCellPosition JR.null][_bottomRightGeographicMapCellPosition JR.null])
      (let/ec jreturn
        (set! _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (set! _topLeftGeographicMapCellPosition (JR.send this jm_getPositionTopLeft_4 _geographicMapInterfaceArray _layer _x _y))
        (set! _geographicMapCellPosition (JR.send this jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5 _geographicMapInterfaceArray _geographicMapCellTypeArray _topLeftGeographicMapCellPosition _velocityProperties _layer))
        (when (eq? _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (begin
            (jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))))
        (set! _topRightGeographicMapCellPosition (JR.send this jm_getPositionTopRight_4 _geographicMapInterfaceArray _layer _x _y))
        (set! _geographicMapCellPosition (JR.send this jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5 _geographicMapInterfaceArray _geographicMapCellTypeArray _topRightGeographicMapCellPosition _velocityProperties _layer))
        (when (eq? _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (begin
            (jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))))
        (set! _bottomLeftGeographicMapCellPosition (JR.send this jm_getPositionBottomLeft_4 _geographicMapInterfaceArray _layer _x _y))
        (set! _geographicMapCellPosition (JR.send this jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5 _geographicMapInterfaceArray _geographicMapCellTypeArray _bottomLeftGeographicMapCellPosition _velocityProperties _layer))
        (when (eq? _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (begin
            (jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))))
        (set! _bottomRightGeographicMapCellPosition (JR.send this jm_getPositionBottomRight_4 _geographicMapInterfaceArray _layer _x _y))
        (set! _geographicMapCellPosition (JR.send this jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5 _geographicMapInterfaceArray _geographicMapCellTypeArray _bottomRightGeographicMapCellPosition _velocityProperties _layer))
        (if (eq? _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (begin
            (void))
            (begin
            (void)))
        (jreturn _geographicMapCellPosition))))
    (define/override (jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5 _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition _velocityProperties _layer)
    (let ([_possibleStepGeographicMapCellPosition JR.null][_tiledLayer JR.null][_hasSolidBlock JR.null][_hasOffMap JR.null])
      (let/ec jreturn
        (if (not (eq? _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (begin
            (set! _possibleStepGeographicMapCellPosition _geographicMapCellPosition)
            (set! _tiledLayer (JR.send (vector-ref _geographicMapInterfaceArray 0) jm_getAllBinaryTiledLayer_0))
            (when (and (and (and (> (JR.send _possibleStepGeographicMapCellPosition jm_getColumn_0) 0) (> (JR.send _possibleStepGeographicMapCellPosition jm_getRow_0) 0)) (< (JR.send _possibleStepGeographicMapCellPosition jm_getColumn_0) (JR.send _tiledLayer jm_getColumns_0))) (< (JR.send _possibleStepGeographicMapCellPosition jm_getRow_0) (JR.send _tiledLayer jm_getRows_0)))
                (begin
                (JR.send (JR.get-field f_geographicMapBehavior this) jm_getCellTypeAt_3 _geographicMapInterfaceArray _geographicMapCellTypeArray _possibleStepGeographicMapCellPosition)
                (set! _hasSolidBlock (JR.send this jm_hasSolidBlock_2 _geographicMapInterfaceArray _geographicMapCellTypeArray))
                (set! _hasOffMap (JR.send this jm_isOffMap_2 _geographicMapInterfaceArray _geographicMapCellTypeArray))
                (if (or _hasSolidBlock _hasOffMap)
                    (begin
                    (JR.set-field! f_previousGeographicMapCellPosition this (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
                    (jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
                    (begin
                    (JR.set-field! f_previousGeographicMapCellPosition this _possibleStepGeographicMapCellPosition)
                    (jreturn _possibleStepGeographicMapCellPosition))))))
            (begin
            (void)))
        (JR.set-field! f_previousGeographicMapCellPosition this (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
    (define/override (jm_moveAndLand_7 _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition _velocityProperties _layer _x _y)
    (let ([_topViewCharacterInterface JR.null])
      (let/ec jreturn
        (if (not (eq? _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (begin
            (set! _topViewCharacterInterface _layer)
            (JR.send _topViewCharacterInterface jm_terrainMove_4 _geographicMapInterfaceArray _geographicMapCellTypeArray _x _y))
            (begin
            (void))))))
    (define/override (jm_move_6 _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer _x _y)
    (let ([_geographicMapCellPosition JR.null])
      (let/ec jreturn
        (set! _geographicMapCellPosition (JR.send this jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6 _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer _x _y))
        (JR.send this jm_moveAndLand_7 _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition _velocityProperties _layer _x _y)
        (if (eq? _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (begin
            (jreturn #f))
            (begin
            (jreturn #t))))))
    (define/override (jm_left_4 _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer)
    (let ([_geographicMapCellPosition JR.null][_possibleStepGeographicMapCellPosition JR.null][_hasSolidBlock JR.null][_topViewCharacterInterface JR.null])
      (let/ec jreturn
        (set! _geographicMapCellPosition (JR.send this jm_getLeftPosition_2 _geographicMapInterfaceArray _layer))
        (when (not (eq? _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (begin
            (set! _possibleStepGeographicMapCellPosition (JR.send (JR.send (vector-ref _geographicMapInterfaceArray 0) jm_getGeographicMapCellPositionFactory_0) jm_getAt_2 (JR.send _geographicMapCellPosition jm_getColumn_0) (JR.i32 (- (JR.send _geographicMapCellPosition jm_getRow_0) 1))))
            (JR.send (JR.get-field f_geographicMapBehavior this) jm_getCellTypeAt_3 _geographicMapInterfaceArray _geographicMapCellTypeArray _possibleStepGeographicMapCellPosition)
            (set! _hasSolidBlock (JR.send this jm_hasSolidBlock_2 _geographicMapInterfaceArray _geographicMapCellTypeArray))
            (if _hasSolidBlock
                (begin
                (if (JR.get-field f_autoStepBlocks this)
                    (begin
                    (set! _topViewCharacterInterface _layer)
                    (JR.send _topViewCharacterInterface jm_leftp_0))
                    (begin
                    (JR.send (JR.send _velocityProperties jm_getVelocityXBasicDecimalP_0) jm_setint_1 0))))
                (begin
                (set! _topViewCharacterInterface _layer)
                (JR.send _topViewCharacterInterface jm_leftp_0))))))))
    (define/override (jm_right_4 _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer)
    (let ([_geographicMapCellPosition JR.null][_possibleStepGeographicMapCellPosition JR.null][_hasSolidBlock JR.null][_topViewCharacterInterface JR.null])
      (let/ec jreturn
        (set! _geographicMapCellPosition (JR.send this jm_getRightPosition_2 _geographicMapInterfaceArray _layer))
        (when (not (eq? _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (begin
            (set! _possibleStepGeographicMapCellPosition (JR.send (JR.send (vector-ref _geographicMapInterfaceArray 0) jm_getGeographicMapCellPositionFactory_0) jm_getAt_2 (JR.send _geographicMapCellPosition jm_getColumn_0) (JR.i32 (- (JR.send _geographicMapCellPosition jm_getRow_0) 1))))
            (JR.send (JR.get-field f_geographicMapBehavior this) jm_getCellTypeAt_3 _geographicMapInterfaceArray _geographicMapCellTypeArray _possibleStepGeographicMapCellPosition)
            (set! _hasSolidBlock (JR.send this jm_hasSolidBlock_2 _geographicMapInterfaceArray _geographicMapCellTypeArray))
            (if _hasSolidBlock
                (begin
                (if (JR.get-field f_autoStepBlocks this)
                    (begin
                    (set! _topViewCharacterInterface _layer)
                    (JR.send _topViewCharacterInterface jm_rightp_0))
                    (begin
                    (JR.send (JR.send _velocityProperties jm_getVelocityXBasicDecimalP_0) jm_setint_1 0))))
                (begin
                (set! _topViewCharacterInterface _layer)
                (JR.send _topViewCharacterInterface jm_rightp_0))))))))))
(define (GeographicMapTopViewGameLayerBehavior2.jclassValue) GeographicMapTopViewGameLayerBehavior2%)
(JR.registerType "GeographicMapTopViewGameLayerBehavior2" GeographicMapTopViewGameLayerBehavior2%)

(JR.registerClass! GeographicMapTopViewGameLayerBehavior2% GeographicMapTopViewLayerBehavior% #f)

(define (GeographicMapTopViewGameLayerBehavior2.jinit_3 this _maxGravityActionIndex _autoStepBlocks _offsetY)
  (GeographicMapTopViewLayerBehavior.jinit_1 this _maxGravityActionIndex)
    (set-field! f_gravityUtil this (GravityUtil.jm_getInstance_0))
    (set-field! f_geographicMapBehavior this (MultiGeographicMapBehavior.jnew_0))
    
    
    (set-field! f_previousGeographicMapCellPosition this (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_autoStepBlocks this _autoStepBlocks)
        (JR.set-field! f_offsetY this _offsetY))))
(define (GeographicMapTopViewGameLayerBehavior2.jnew_3 _maxGravityActionIndex _autoStepBlocks _offsetY)
  (JR.clinitChain GeographicMapTopViewLayerBehavior%)
  (define this (new GeographicMapTopViewGameLayerBehavior2% [jclass "GeographicMapTopViewGameLayerBehavior2"]))
  (GeographicMapTopViewGameLayerBehavior2.jinit_3 this _maxGravityActionIndex _autoStepBlocks _offsetY)
  this)



