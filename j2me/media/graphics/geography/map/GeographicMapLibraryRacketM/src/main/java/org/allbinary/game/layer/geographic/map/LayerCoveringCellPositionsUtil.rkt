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
(lazy-require ["../../../../../../org/allbinary/media/graphics/geography/map/CellPositionsUtil.rkt" (CellPositionsUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define LayerCoveringCellPositionsUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.geographic.map.LayerCoveringCellPositionsUtil")
    (field [f_cellPositionsUtil JR.null])
    (define/public (jm_getAllXY_5 _geographicMapInterface _layerInterface _x _y _reusableList)
    (let ([_topLeftGeographicMapCellPosition JR.null])
      (let/ec jreturn
        (set! _topLeftGeographicMapCellPosition (JR.send _geographicMapInterface jm_getCellPositionAtXY_2 _x _y))
        (jreturn (JR.send this jm_getAll_4 _geographicMapInterface _topLeftGeographicMapCellPosition _layerInterface _reusableList)))))
    (define/public (jm_getAll_4 _geographicMapInterface _topLeftGeographicMapCellPosition _layerInterface _reusableList)
    (let ([_columns JR.null][_rows JR.null])
      (let/ec jreturn
        (JR.send _reusableList jm_clear_0)
        (set! _columns (JR.idiv (JR.send _layerInterface jm_getWidth_0) (JR.send (JR.send _geographicMapInterface jm_getAllBinaryTiledLayer_0) jm_getCellWidth_0)))
        (set! _rows (JR.idiv (JR.send _layerInterface jm_getHeight_0) (JR.send (JR.send _geographicMapInterface jm_getAllBinaryTiledLayer_0) jm_getCellHeight_0)))
        (when (= _columns 0)
            (begin
            (set! _columns 1)))
        (when (= _rows 0)
            (begin
            (set! _rows 1)))
        (jreturn (JR.send (JR.get-field f_cellPositionsUtil this) jm_getAll_5 _geographicMapInterface _topLeftGeographicMapCellPosition _columns _rows _reusableList)))))))
(define (LayerCoveringCellPositionsUtil.jclassValue) LayerCoveringCellPositionsUtil%)
(JR.registerType "LayerCoveringCellPositionsUtil" LayerCoveringCellPositionsUtil%)

(define LayerCoveringCellPositionsUtil.jcell_instance 'jnone)
(define (LayerCoveringCellPositionsUtil.jstatic_instance)
  (when (eq? LayerCoveringCellPositionsUtil.jcell_instance 'jnone) (set! LayerCoveringCellPositionsUtil.jcell_instance (LayerCoveringCellPositionsUtil.jnew_0)))
  LayerCoveringCellPositionsUtil.jcell_instance)
(define (LayerCoveringCellPositionsUtil.jsetstatic_instance value) (set! LayerCoveringCellPositionsUtil.jcell_instance value))

(define (LayerCoveringCellPositionsUtil.jinit_0 this)
    (set-field! f_cellPositionsUtil this (CellPositionsUtil.jm_getInstance_0))
  (void))
(define (LayerCoveringCellPositionsUtil.jnew_0)
  (define this (new LayerCoveringCellPositionsUtil% [jclass "LayerCoveringCellPositionsUtil"]))
  (LayerCoveringCellPositionsUtil.jinit_0 this)
  this)

(define (LayerCoveringCellPositionsUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (LayerCoveringCellPositionsUtil.jstatic_instance)))))



