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
;; package org.allbinary.media.graphics.geography.map.racetrack.drop

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "./RaceTrackDropCellPositionGenerator.rkt")
(lazy-require ["../../../../../../../../org/allbinary/game/layer/drop/DropLayerFactory.rkt" (DropLayerFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/game/layer/pickup/PickupLayerCircularStaticPool.rkt" (PickupLayerCircularStaticPool.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/game/rand/MyRandomFactory.rkt" (MyRandomFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./RaceTrackDropCellPositionGenerator.rkt"))

(define RaceTrackRandomDropCellPositionGenerator%
  (class RaceTrackDropCellPositionGenerator%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackRandomDropCellPositionGenerator")
    (field [f_myRandomFactory JR.null])
    (field [f_cellsPerRowOrColumn 0])
    (field [f_totalCells 0])
    (field [f_rowArray JR.null])
    (field [f_columnArray JR.null])
    (field [f_cellWidth 0])
    (field [f_cellHeight 0])
    (define/override (jm_update_2 _allBinaryGameLayerManager _geographicMapInterface)
    (let ([_tiledLayer JR.null])
      (let/ec jreturn
        (super jm_update_2 _allBinaryGameLayerManager _geographicMapInterface)
        (set! _tiledLayer (JR.send _geographicMapInterface jm_getAllBinaryTiledLayer_0))
        (JR.set-field! f_cellWidth this (JR.idiv (JR.send _tiledLayer jm_getCellWidth_0) (JR.get-field f_cellsPerRowOrColumn this)))
        (JR.set-field! f_cellHeight this (JR.idiv (JR.send _tiledLayer jm_getCellHeight_0) (JR.get-field f_cellsPerRowOrColumn this))))))
    (define/override (jm_drop_2 _allBinaryLayerManager _index)
    (let ([_geographicMapCellPosition JR.null][_point JR.null][_randomCell JR.null][_row JR.null][_column JR.null][_x JR.null][_y JR.null][_pickedUpLayerInterfaceFactory JR.null][_tiledLayer JR.null][_pickupLayer JR.null])
      (let/ec jreturn
        (set! _geographicMapCellPosition (JR.send (JR.get-field f_list this) jm_get_1 _index))
        (set! _point (JR.send _geographicMapCellPosition jm_getPoint_0))
        (set! _randomCell (JR.send (JR.get-field f_myRandomFactory this) jm_getAbsoluteNextInt_1 (JR.get-field f_totalCells this)))
        (set! _row (vector-ref (JR.get-field f_rowArray this) _randomCell))
        (set! _column (vector-ref (JR.get-field f_columnArray this) _randomCell))
        (set! _x (JR.i32 (+ (JR.send _point jm_getX_0) (JR.i32 (* _row (JR.get-field f_cellWidth this))))))
        (set! _y (JR.i32 (+ (JR.send _point jm_getY_0) (JR.i32 (* _column (JR.get-field f_cellHeight this))))))
        (set! _pickedUpLayerInterfaceFactory (JR.send (DropLayerFactory.jm_getInstance_0) jm_getRandomInstance_0))
        (set! _tiledLayer (JR.send (JR.get-field f_raceTrackGeographicMap this) jm_getAllBinaryTiledLayer_0))
        (set! _pickupLayer (JR.send (PickupLayerCircularStaticPool.jm_getInstance_0) jm_getInstanceXYZ_4 _pickedUpLayerInterfaceFactory _x _y (JR.i32 (+ (JR.send _tiledLayer jm_getZP_0) 3))))
        (JR.send _pickupLayer jm_setTiledLayer_1 _tiledLayer)
        (JR.send _allBinaryLayerManager jm_append_1 _pickupLayer))))))
(define (RaceTrackRandomDropCellPositionGenerator.jclassValue) RaceTrackRandomDropCellPositionGenerator%)
(JR.registerType "RaceTrackRandomDropCellPositionGenerator" RaceTrackRandomDropCellPositionGenerator%)

(JR.registerClass! RaceTrackRandomDropCellPositionGenerator% RaceTrackDropCellPositionGenerator% #f)

(define RaceTrackRandomDropCellPositionGenerator.jcell_SINGLETON 'jnone)
(define (RaceTrackRandomDropCellPositionGenerator.jstatic_SINGLETON)
  (JR.clinitChain RaceTrackDropCellPositionGenerator%)
  (when (eq? RaceTrackRandomDropCellPositionGenerator.jcell_SINGLETON 'jnone) (set! RaceTrackRandomDropCellPositionGenerator.jcell_SINGLETON (RaceTrackRandomDropCellPositionGenerator.jnew_0)))
  RaceTrackRandomDropCellPositionGenerator.jcell_SINGLETON)
(define (RaceTrackRandomDropCellPositionGenerator.jsetstatic_SINGLETON value)
  (JR.clinitChain RaceTrackDropCellPositionGenerator%) (set! RaceTrackRandomDropCellPositionGenerator.jcell_SINGLETON value))

(define (RaceTrackRandomDropCellPositionGenerator.jinit_0 this)
  (RaceTrackDropCellPositionGenerator.jinit_0 this)
    (set-field! f_myRandomFactory this (MyRandomFactory.jm_getInstance_0))
    (set-field! f_cellsPerRowOrColumn this 3)
    (set-field! f_totalCells this (JR.i32 (* (JR.get-field f_cellsPerRowOrColumn this) (JR.get-field f_cellsPerRowOrColumn this))))
    (set-field! f_rowArray this (JR.typedArray #\I (vector 0 1 2 0 1 2 0 1 2)))
    (set-field! f_columnArray this (JR.typedArray #\I (vector 0 0 0 1 1 1 2 2 2)))
    
    
    (let ()
      (let/ec jreturn (void))))
(define (RaceTrackRandomDropCellPositionGenerator.jnew_0)
  (JR.clinitChain RaceTrackDropCellPositionGenerator%)
  (define this (new RaceTrackRandomDropCellPositionGenerator% [jclass "RaceTrackRandomDropCellPositionGenerator"]))
  (RaceTrackRandomDropCellPositionGenerator.jinit_0 this)
  this)

(define (RaceTrackRandomDropCellPositionGenerator.jm_getInstance_0)
  (JR.clinitChain RaceTrackDropCellPositionGenerator%)
    (let ()
      (let/ec jreturn
        (jreturn (RaceTrackRandomDropCellPositionGenerator.jstatic_SINGLETON)))))



