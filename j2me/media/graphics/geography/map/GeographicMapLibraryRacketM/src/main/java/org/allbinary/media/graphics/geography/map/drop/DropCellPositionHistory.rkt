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
;; package org.allbinary.media.graphics.geography.map.drop

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/graphics/CellPositionFactory.rkt" (CellPositionFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/layer/AllBinaryLayer.rkt" (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER)])
(provide (all-defined-out))

(define DropCellPositionHistory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory")
    (field [f_cellPositionFactory JR.null])
    (field [f_positionList JR.null])
    (field [f_layerList JR.null])
    (define/public (jm_add_2 _cellPosition _layerInterface)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_positionList this) jm_add_1 _cellPosition)
        (JR.send (JR.get-field f_layerList this) jm_add_1 _layerInterface))))
    (define/public (jm_addAll_2 _list _layerInterface)
    (let ([_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.i32 (- (JR.send _list jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (JR.send this jm_add_2 (JR.send _list jm_get_1 _index) _layerInterface))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))
    (define/public (jm_remove_1 _cellPosition)
    (let ([_index JR.null])
      (let/ec jreturn
        (set! _index (JR.send (JR.get-field f_positionList this) jm_indexOf_1 _cellPosition))
        (when (>= _index 0)
            (begin
            (JR.send (JR.get-field f_positionList this) jm_removeAt_1 _index)
            (JR.send (JR.get-field f_layerList this) jm_removeAt_1 _index))))))
    (define/public (jm_removeAll_1 _layerInterface)
    (let ([_index JR.null])
      (let/ec jreturn
        (set! _index 0)
        (let/ec jbreak (let jloop () (when (not (= _index (JR.i32 (- 1))))
                (let/ec jcontinue
            (set! _index (JR.send (JR.get-field f_layerList this) jm_indexOf_1 _layerInterface))
            (when (>= _index 0)
                (begin
                (JR.send (JR.get-field f_positionList this) jm_removeAt_1 _index)
                (JR.send (JR.get-field f_layerList this) jm_removeAt_1 _index)))) (jloop)))))))
    (define/public (jm_clear_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_positionList this) jm_clear_0)
        (JR.send (JR.get-field f_layerList this) jm_clear_0))))
    (define/public (jm_isCellPositionWithDrop_1 _cellPosition)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_positionList this) jm_contains_1 _cellPosition)))))
    (define/public (jm_anyCellPositionWithDrop_1 _list)
    (let ([_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.i32 (- (JR.send _list jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (when (JR.send this jm_isCellPositionWithDrop_1 (JR.send _list jm_get_1 _index))
                (begin
                (jreturn #t))))
                (set! _index (JR.i32 (- _index 1))) (jloop)))))
        (jreturn #f))))
    (define/public (jm_getCellPositionWithDrop_1 _list)
    (let ([_cellPosition JR.null][_index JR.null])
      (let/ec jreturn
        (set! _cellPosition JR.null)
        (begin
            (set! _index (JR.i32 (- (JR.send _list jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _cellPosition (JR.send _list jm_get_1 _index))
            (when (JR.send this jm_isCellPositionWithDrop_1 _cellPosition)
                (begin
                (jreturn _cellPosition))))
                (set! _index (JR.i32 (- _index 1))) (jloop)))))
        (jreturn (JR.get-field f_NONE (JR.get-field f_cellPositionFactory this))))))
    (define/public (jm_getLayerInterface_1 _cellPosition)
    (let ([_index JR.null])
      (let/ec jreturn
        (set! _index (JR.send (JR.get-field f_positionList this) jm_indexOf_1 _cellPosition))
        (if (>= _index 0)
            (begin
            (jreturn (JR.send (JR.get-field f_layerList this) jm_get_1 _index)))
            (begin
            (jreturn (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER)))))))))
(define (DropCellPositionHistory.jclassValue) DropCellPositionHistory%)
(JR.registerType "DropCellPositionHistory" DropCellPositionHistory%)

(define DropCellPositionHistory.jcell_SINGLETON 'jnone)
(define (DropCellPositionHistory.jstatic_SINGLETON)
  (when (eq? DropCellPositionHistory.jcell_SINGLETON 'jnone) (set! DropCellPositionHistory.jcell_SINGLETON (DropCellPositionHistory.jnew_0)))
  DropCellPositionHistory.jcell_SINGLETON)
(define (DropCellPositionHistory.jsetstatic_SINGLETON value) (set! DropCellPositionHistory.jcell_SINGLETON value))

(define (DropCellPositionHistory.jinit_0 this)
    (set-field! f_cellPositionFactory this (CellPositionFactory.jm_getInstance_0))
    (set-field! f_positionList this (BasicArrayListD.jnew_0))
    (set-field! f_layerList this (BasicArrayListD.jnew_0))
  (void))
(define (DropCellPositionHistory.jnew_0)
  (define this (new DropCellPositionHistory% [jclass "DropCellPositionHistory"]))
  (DropCellPositionHistory.jinit_0 this)
  this)

(define (DropCellPositionHistory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (DropCellPositionHistory.jstatic_SINGLETON)))))



