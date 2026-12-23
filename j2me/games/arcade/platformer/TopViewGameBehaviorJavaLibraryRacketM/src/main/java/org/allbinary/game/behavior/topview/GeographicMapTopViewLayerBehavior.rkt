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
  "./TopViewGameLayerBehavior.rkt")
(lazy-require ["../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.rkt" (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)])
(provide (all-defined-out))
(provide (all-from-out "./TopViewGameLayerBehavior.rkt"))

(define GeographicMapTopViewLayerBehavior%
  (class TopViewGameLayerBehavior%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.behavior.topview.GeographicMapTopViewLayerBehavior")
    (define/public (jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6 _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer _x _y)
    (let ()
      (let/ec jreturn
        (jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
    (define/public (jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5 _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition _velocityProperties _layer)
    (let ()
      (let/ec jreturn
        (jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
    (define/public (jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5 _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPositionList _velocityProperties _layer)
    (let ()
      (let/ec jreturn
        (jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
    (define/public (jm_gravity_4 _velocityProperties _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_left_4 _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_move_6 _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer _x _y)
    (let ()
      (let/ec jreturn
        (jreturn #f))))
    (define/public (jm_moveAndLand_7 _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition _velocityProperties _layer _x _y)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_right_4 _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_hasSolidBlock_2 _geographicMapInterfaceArray _geographicMapCellTypeArray)
    (let ([_size JR.null][_basicTopViewGeographicMapCellTypeFactory JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.length _geographicMapInterfaceArray))
        (set! _basicTopViewGeographicMapCellTypeFactory JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _basicTopViewGeographicMapCellTypeFactory (JR.send (vector-ref _geographicMapInterfaceArray _index) jm_getGeographicMapCellTypeFactory_0))
            (when (JR.send (JR.get-field f_BLOCK_CELL_TYPE _basicTopViewGeographicMapCellTypeFactory) jm_isType_1 (vector-ref _geographicMapCellTypeArray _index))
                (begin
                (jreturn #t))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn #f))))
    (define/public (jm_isOffMap_2 _geographicMapInterfaceArray _geographicMapCellTypeArray)
    (let ([_size JR.null][_basicTopViewGeographicMapCellTypeFactory JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.length _geographicMapInterfaceArray))
        (set! _basicTopViewGeographicMapCellTypeFactory JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _basicTopViewGeographicMapCellTypeFactory (JR.send (vector-ref _geographicMapInterfaceArray _index) jm_getGeographicMapCellTypeFactory_0))
            (when (JR.send (JR.get-field f_OFF_MAP_CELL_TYPE _basicTopViewGeographicMapCellTypeFactory) jm_isType_1 (vector-ref _geographicMapCellTypeArray _index))
                (begin
                (jreturn #t))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn #f))))))
(define (GeographicMapTopViewLayerBehavior.jclassValue) GeographicMapTopViewLayerBehavior%)
(JR.registerType "GeographicMapTopViewLayerBehavior" GeographicMapTopViewLayerBehavior%)

(JR.registerClass! GeographicMapTopViewLayerBehavior% TopViewGameLayerBehavior% #f)

(define (GeographicMapTopViewLayerBehavior.jinit_1 this _maxGravityActionIndex)
  (TopViewGameLayerBehavior.jinit_1 this _maxGravityActionIndex)
    (let ()
      (let/ec jreturn
        (void))))
(define (GeographicMapTopViewLayerBehavior.jnew_1 _maxGravityActionIndex)
  (JR.clinitChain TopViewGameLayerBehavior%)
  (define this (new GeographicMapTopViewLayerBehavior% [jclass "GeographicMapTopViewLayerBehavior"]))
  (GeographicMapTopViewLayerBehavior.jinit_1 this _maxGravityActionIndex)
  this)



