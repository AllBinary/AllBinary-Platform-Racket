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
;; package org.allbinary.game.layer.geographic.map

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.rkt" (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)])
(provide (all-defined-out))

(define LayerPartialCellPositionsUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.geographic.map.LayerPartialCellPositionsUtil")
    (define/public (jm_getAll_3 _geographicMapInterface _layerInterface _reusableList)
    (let ([_topLeftGeographicMapCellPosition JR.null][_topRightGeographicMapCellPosition JR.null][_bottomLeftGeographicMapCellPosition JR.null][_bottomRightGeographicMapCellPosition JR.null])
      (let/ec jreturn
        (JR.send _reusableList jm_clear_0)
        (set! _topLeftGeographicMapCellPosition (JR.send _geographicMapInterface jm_getCellPositionAtXYNoThrow_2 (JR.send _layerInterface jm_getXP_0) (JR.send _layerInterface jm_getYP_0)))
        (set! _topRightGeographicMapCellPosition (JR.send _geographicMapInterface jm_getCellPositionAtXYNoThrow_2 (JR.i32 (+ (JR.send _layerInterface jm_getXP_0) (JR.send _layerInterface jm_getWidth_0))) (JR.send _layerInterface jm_getYP_0)))
        (set! _bottomLeftGeographicMapCellPosition (JR.send _geographicMapInterface jm_getCellPositionAtXYNoThrow_2 (JR.send _layerInterface jm_getXP_0) (JR.i32 (+ (JR.send _layerInterface jm_getYP_0) (JR.send _layerInterface jm_getHeight_0)))))
        (set! _bottomRightGeographicMapCellPosition (JR.send _geographicMapInterface jm_getCellPositionAtXYNoThrow_2 (JR.i32 (+ (JR.send _layerInterface jm_getXP_0) (JR.send _layerInterface jm_getWidth_0))) (JR.i32 (+ (JR.send _layerInterface jm_getYP_0) (JR.send _layerInterface jm_getHeight_0)))))
        (when (not (eq? _topLeftGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (begin
            (JR.send _reusableList jm_add_1 _topLeftGeographicMapCellPosition)))
        (when (and (not (eq? _topRightGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) (not (eq? _topLeftGeographicMapCellPosition _topRightGeographicMapCellPosition)))
            (begin
            (JR.send _reusableList jm_add_1 _topRightGeographicMapCellPosition)))
        (when (and (not (eq? _bottomLeftGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) (not (JR.send _reusableList jm_contains_1 _bottomLeftGeographicMapCellPosition)))
            (begin
            (JR.send _reusableList jm_add_1 _bottomLeftGeographicMapCellPosition)))
        (when (and (not (eq? _bottomRightGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) (not (JR.send _reusableList jm_contains_1 _bottomRightGeographicMapCellPosition)))
            (begin
            (JR.send _reusableList jm_add_1 _bottomRightGeographicMapCellPosition)))
        (jreturn _reusableList))))
    (define/public (jm_getAllDXY_5 _geographicMapInterface _layerInterface _dx _dy _reusableList)
    (let ([_topLeftGeographicMapCellPosition JR.null][_topRightGeographicMapCellPosition JR.null][_bottomLeftGeographicMapCellPosition JR.null][_bottomRightGeographicMapCellPosition JR.null])
      (let/ec jreturn
        (JR.send _reusableList jm_clear_0)
        (set! _topLeftGeographicMapCellPosition (JR.send _geographicMapInterface jm_getCellPositionAtXYNoThrow_2 (JR.i32 (+ (JR.send _layerInterface jm_getXP_0) _dx)) (JR.i32 (+ (JR.send _layerInterface jm_getYP_0) _dy))))
        (set! _topRightGeographicMapCellPosition (JR.send _geographicMapInterface jm_getCellPositionAtXYNoThrow_2 (JR.i32 (+ (JR.i32 (+ (JR.send _layerInterface jm_getXP_0) (JR.send _layerInterface jm_getWidth_0))) _dx)) (JR.i32 (+ (JR.send _layerInterface jm_getYP_0) _dy))))
        (set! _bottomLeftGeographicMapCellPosition (JR.send _geographicMapInterface jm_getCellPositionAtXYNoThrow_2 (JR.i32 (+ (JR.send _layerInterface jm_getXP_0) _dx)) (JR.i32 (+ (JR.i32 (+ (JR.send _layerInterface jm_getYP_0) (JR.send _layerInterface jm_getHeight_0))) _dy))))
        (set! _bottomRightGeographicMapCellPosition (JR.send _geographicMapInterface jm_getCellPositionAtXYNoThrow_2 (JR.i32 (+ (JR.i32 (+ (JR.send _layerInterface jm_getXP_0) (JR.send _layerInterface jm_getWidth_0))) _dx)) (JR.i32 (+ (JR.i32 (+ (JR.send _layerInterface jm_getYP_0) (JR.send _layerInterface jm_getHeight_0))) _dy))))
        (when (not (eq? _topLeftGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (begin
            (JR.send _reusableList jm_add_1 _topLeftGeographicMapCellPosition)))
        (when (and (not (eq? _topRightGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) (not (eq? _topLeftGeographicMapCellPosition _topRightGeographicMapCellPosition)))
            (begin
            (JR.send _reusableList jm_add_1 _topRightGeographicMapCellPosition)))
        (when (and (not (eq? _bottomLeftGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) (not (JR.send _reusableList jm_contains_1 _bottomLeftGeographicMapCellPosition)))
            (begin
            (JR.send _reusableList jm_add_1 _bottomLeftGeographicMapCellPosition)))
        (when (and (not (eq? _bottomRightGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) (not (JR.send _reusableList jm_contains_1 _bottomRightGeographicMapCellPosition)))
            (begin
            (JR.send _reusableList jm_add_1 _bottomRightGeographicMapCellPosition)))
        (jreturn _reusableList))))))
(define (LayerPartialCellPositionsUtil.jclassValue) LayerPartialCellPositionsUtil%)
(JR.registerType "LayerPartialCellPositionsUtil" LayerPartialCellPositionsUtil%)

(define LayerPartialCellPositionsUtil.jcell_instance 'jnone)
(define (LayerPartialCellPositionsUtil.jstatic_instance)
  (when (eq? LayerPartialCellPositionsUtil.jcell_instance 'jnone) (set! LayerPartialCellPositionsUtil.jcell_instance (LayerPartialCellPositionsUtil.jnew_0)))
  LayerPartialCellPositionsUtil.jcell_instance)
(define (LayerPartialCellPositionsUtil.jsetstatic_instance value) (set! LayerPartialCellPositionsUtil.jcell_instance value))

(define (LayerPartialCellPositionsUtil.jinit_0 this)
  (void))
(define (LayerPartialCellPositionsUtil.jnew_0)
  (define this (new LayerPartialCellPositionsUtil% [jclass "LayerPartialCellPositionsUtil"]))
  (LayerPartialCellPositionsUtil.jinit_0 this)
  this)

(define (LayerPartialCellPositionsUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (LayerPartialCellPositionsUtil.jstatic_instance)))))



