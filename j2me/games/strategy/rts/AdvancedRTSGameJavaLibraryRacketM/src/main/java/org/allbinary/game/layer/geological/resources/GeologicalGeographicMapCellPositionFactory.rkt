#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2002 AllBinary 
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
;; package org.allbinary.game.layer.geological.resources

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/game/rand/MyRandomFactory.rkt" (MyRandomFactory.jm_getInstance_0)])
(lazy-require ["./GeologicalGeographicMapCellPosition.rkt" (GeologicalGeographicMapCellPosition.jnew_7)])
(lazy-require ["./GeologicalResource.rkt" (GeologicalResource.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInterface.rkt"))

(define GeologicalGeographicMapCellPositionFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPositionFactory")
    (field [f_resourcePerMapCellType JR.null])
    (define/public (jm_getInstance_7 _geographicMapInterface _i_column _i_row _columns _rows _width _height)
    (let ([_tiledLayer JR.null][_resources JR.null])
      (let/ec jreturn
        (set! _tiledLayer (JR.send _geographicMapInterface jm_getAllBinaryTiledLayer_0))
        (set! _resources (JR.i32 (+ (vector-ref (JR.get-field f_resourcePerMapCellType this) (JR.send _tiledLayer jm_getCell_2 _i_column _i_row)) (JR.send (MyRandomFactory.jm_getInstance_0) jm_getAbsoluteNextInt_1 1000))))
        (jreturn (GeologicalGeographicMapCellPosition.jnew_7 _i_column _i_row _columns _rows _width _height (GeologicalResource.jnew_1 _resources))))))))
(define (GeologicalGeographicMapCellPositionFactory.jclassValue) GeologicalGeographicMapCellPositionFactory%)
(JR.registerType "GeologicalGeographicMapCellPositionFactory" GeologicalGeographicMapCellPositionFactory%)

(define (GeologicalGeographicMapCellPositionFactory.jinit_1 this _resourcePerMapCellType)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_resourcePerMapCellType this _resourcePerMapCellType))))
(define (GeologicalGeographicMapCellPositionFactory.jnew_1 _resourcePerMapCellType)
  (define this (new GeologicalGeographicMapCellPositionFactory% [jclass "GeologicalGeographicMapCellPositionFactory"]))
  (GeologicalGeographicMapCellPositionFactory.jinit_1 this _resourcePerMapCellType)
  this)



