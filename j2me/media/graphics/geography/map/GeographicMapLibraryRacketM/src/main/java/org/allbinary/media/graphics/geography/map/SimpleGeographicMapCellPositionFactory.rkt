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
;; package org.allbinary.media.graphics.geography.map

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "./GeographicMapCellPositionFactoryInterface.rkt")
(lazy-require ["./GeographicMapCellPosition.rkt" (GeographicMapCellPosition.jnew_6)])
(provide (all-defined-out))
(provide (all-from-out "./GeographicMapCellPositionFactoryInterface.rkt"))

(define SimpleGeographicMapCellPositionFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory")
    (define/public (jm_getInstance_7 _geographicMapInterface _i_column _i_row _columns _rows _width _height)
    (let ()
      (let/ec jreturn
        (jreturn (GeographicMapCellPosition.jnew_6 _i_column _i_row _columns _rows _width _height)))))))
(define (SimpleGeographicMapCellPositionFactory.jclassValue) SimpleGeographicMapCellPositionFactory%)
(JR.registerType "SimpleGeographicMapCellPositionFactory" SimpleGeographicMapCellPositionFactory%)

(define SimpleGeographicMapCellPositionFactory.jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION 'jnone)
(define (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)
  (when (eq? SimpleGeographicMapCellPositionFactory.jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION 'jnone) (set! SimpleGeographicMapCellPositionFactory.jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION (GeographicMapCellPosition.jnew_6 (JR.i32 (- 1)) (JR.i32 (- 1)) (JR.i32 (- 1)) (JR.i32 (- 1)) (JR.i32 (- 1)) (JR.i32 (- 1)))))
  SimpleGeographicMapCellPositionFactory.jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION)
(define (SimpleGeographicMapCellPositionFactory.jsetstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION value) (set! SimpleGeographicMapCellPositionFactory.jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION value))

(define (SimpleGeographicMapCellPositionFactory.jinit_0 this)
  (void))
(define (SimpleGeographicMapCellPositionFactory.jnew_0)
  (define this (new SimpleGeographicMapCellPositionFactory% [jclass "SimpleGeographicMapCellPositionFactory"]))
  (SimpleGeographicMapCellPositionFactory.jinit_0 this)
  this)



