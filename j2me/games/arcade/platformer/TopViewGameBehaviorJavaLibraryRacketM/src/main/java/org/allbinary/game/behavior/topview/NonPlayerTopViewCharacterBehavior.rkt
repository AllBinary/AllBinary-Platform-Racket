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
  "./TopViewCharacterBehavior.rkt")
(lazy-require ["../../../../../org/allbinary/media/graphics/geography/map/MultiGeographicMapBehavior.rkt" (MultiGeographicMapBehavior.jnew_0)])
(lazy-require ["../../../../../org/allbinary/direction/DirectionFactory.rkt" (DirectionFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/terrain/BasicTerrainInfo.rkt" (BasicTerrainInfo.jnew_1)])
(lazy-require ["../../../../../org/allbinary/game/terrain/TerrainEventCircularStaticPool.rkt" (TerrainEventCircularStaticPool.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/terrain/TerrainEventHandler.rkt" (TerrainEventHandler.jm_getInstance_1)])
(lazy-require ["../../../../../org/allbinary/math/AngleFactory.rkt" (AngleFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.rkt" (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)])
(provide (all-defined-out))
(provide (all-from-out "./TopViewCharacterBehavior.rkt"))

(define NonPlayerTopViewCharacterBehavior%
  (class TopViewCharacterBehavior%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.behavior.topview.NonPlayerTopViewCharacterBehavior")
    (field [f_geographicMapBehavior JR.null])
    (field [f_CLIFF JR.null])
    (define/public (jm_terrainEvent_7 _layer _direction _x _y _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition)
    (let ([_maxColumns JR.null][_nextTerrainGeographicMapCellPosition JR.null][_geographicMapCellPositionFactory JR.null][_hasSolidBlock JR.null][_terrainEvent JR.null])
      (let/ec jreturn
        (set! _maxColumns (JR.send (JR.send (vector-ref _geographicMapInterfaceArray 0) jm_getAllBinaryTiledLayer_0) jm_getColumns_0))
        (when (and (> (JR.send _geographicMapCellPosition jm_getColumn_0) 0) (< (JR.send _geographicMapCellPosition jm_getColumn_0) _maxColumns))
            (begin
            (set! _nextTerrainGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (set! _geographicMapCellPositionFactory (JR.send (vector-ref _geographicMapInterfaceArray 0) jm_getGeographicMapCellPositionFactory_0))
            (if (eq? _direction (JR.get-field f_LEFT (DirectionFactory.jm_getInstance_0)))
                (begin
                (set! _nextTerrainGeographicMapCellPosition (JR.send _geographicMapCellPositionFactory jm_getAt_2 (JR.i32 (- (JR.send _geographicMapCellPosition jm_getColumn_0) 1)) (JR.send _geographicMapCellPosition jm_getRow_0))))
                (when (eq? _direction (JR.get-field f_RIGHT (DirectionFactory.jm_getInstance_0)))
                (begin
                (set! _nextTerrainGeographicMapCellPosition (JR.send _geographicMapCellPositionFactory jm_getAt_2 (JR.i32 (+ (JR.send _geographicMapCellPosition jm_getColumn_0) 1)) (JR.send _geographicMapCellPosition jm_getRow_0))))))
            (JR.send (JR.get-field f_geographicMapBehavior this) jm_getCellTypeAt_3 _geographicMapInterfaceArray _geographicMapCellTypeArray _nextTerrainGeographicMapCellPosition)
            (set! _hasSolidBlock (JR.send this jm_hasSolidBlock_2 _geographicMapInterfaceArray _geographicMapCellTypeArray))
            (when (not _hasSolidBlock)
                (begin
                (set! _terrainEvent (JR.send (TerrainEventCircularStaticPool.jm_getInstance_0) jm_getNext_1 (JR.get-field f_CLIFF this)))
                (JR.send (TerrainEventHandler.jm_getInstance_1 _layer) jm_fireEvent_1 _terrainEvent))))))))
    (define/override (jm_terrainMove_4 _layer _geographicMapInterfaceArray _x _y)
    (let ()
      (let/ec jreturn
        (JR.send _layer jm_moveDXY_2 _x _y))))))
(define (NonPlayerTopViewCharacterBehavior.jclassValue) NonPlayerTopViewCharacterBehavior%)
(JR.registerType "NonPlayerTopViewCharacterBehavior" NonPlayerTopViewCharacterBehavior%)

(JR.registerClass! NonPlayerTopViewCharacterBehavior% TopViewCharacterBehavior% #f)

(define (NonPlayerTopViewCharacterBehavior.jinit_0 this)
  (TopViewCharacterBehavior.jinit_0 this)
    (set-field! f_geographicMapBehavior this (MultiGeographicMapBehavior.jnew_0))
    (set-field! f_CLIFF this (BasicTerrainInfo.jnew_1 (JR.get-field f_DOWN (AngleFactory.jm_getInstance_0))))
  (void))
(define (NonPlayerTopViewCharacterBehavior.jnew_0)
  (JR.clinitChain TopViewCharacterBehavior%)
  (define this (new NonPlayerTopViewCharacterBehavior% [jclass "NonPlayerTopViewCharacterBehavior"]))
  (NonPlayerTopViewCharacterBehavior.jinit_0 this)
  this)



