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
  "../../../../../../../allbinary_java.rkt"
  "./BaseDropCellPositionGenerator.rkt")
(lazy-require ["../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/game/rand/MyRandomFactory.rkt" (MyRandomFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./BaseDropCellPositionGenerator.rkt"))

(define AnyRandomDropCellPositionGenerator%
  (class BaseDropCellPositionGenerator%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.drop.AnyRandomDropCellPositionGenerator")
    (field [f_list JR.null])
    (field [f_geographicMapInterface JR.null])
    (define/override (jm_update_2 _allBinaryGameLayerManager _geographicMapInterface)
    (let ([_basicGeographicMapCellPositionFactory JR.null][_randomFactory JR.null][_tiledLayer JR.null][_total JR.null][_randomColumn JR.null][_randomRow JR.null][_geographicMapCellPosition JR.null][_index JR.null])
      (let/ec jreturn
        (JR.set-field! f_geographicMapInterface this _geographicMapInterface)
        (set! _basicGeographicMapCellPositionFactory (JR.send _geographicMapInterface jm_getGeographicMapCellPositionFactory_0))
        (set! _randomFactory (MyRandomFactory.jm_getInstance_0))
        (set! _tiledLayer (JR.send _geographicMapInterface jm_getAllBinaryTiledLayer_0))
        (set! _total (JR.i32 (* (JR.send _tiledLayer jm_getColumns_0) (JR.send _tiledLayer jm_getRows_0))))
        (set! _randomColumn 0)
        (set! _randomRow 0)
        (set! _geographicMapCellPosition JR.null)
        (begin
            (set! _index _total)
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (set! _randomColumn (JR.send _randomFactory jm_getAbsoluteNextInt_1 (JR.send _tiledLayer jm_getColumns_0)))
            (set! _randomRow (JR.send _randomFactory jm_getAbsoluteNextInt_1 (JR.send _tiledLayer jm_getRows_0)))
            (set! _geographicMapCellPosition (JR.send _basicGeographicMapCellPositionFactory jm_getAt_2 _randomColumn _randomRow))
            (when (JR.send this jm_isDropAllowedAt_1 _geographicMapCellPosition)
                (begin
                (JR.send (JR.get-field f_list this) jm_add_1 _geographicMapCellPosition)))) (jloop))))))))
    (define/override (jm_processTick_1 _allBinaryLayerManager)
    (let ()
      (let/ec jreturn (void))))))
(define (AnyRandomDropCellPositionGenerator.jclassValue) AnyRandomDropCellPositionGenerator%)
(JR.registerType "AnyRandomDropCellPositionGenerator" AnyRandomDropCellPositionGenerator%)

(JR.registerClass! AnyRandomDropCellPositionGenerator% BaseDropCellPositionGenerator% #f)

(define (AnyRandomDropCellPositionGenerator.jinit_0 this)
  (BaseDropCellPositionGenerator.jinit_0 this)
    (set-field! f_list this (BasicArrayListD.jnew_0))
    (set-field! f_geographicMapInterface this (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
  (void))
(define (AnyRandomDropCellPositionGenerator.jnew_0)
  (JR.clinitChain BaseDropCellPositionGenerator%)
  (define this (new AnyRandomDropCellPositionGenerator% [jclass "AnyRandomDropCellPositionGenerator"]))
  (AnyRandomDropCellPositionGenerator.jinit_0 this)
  this)



