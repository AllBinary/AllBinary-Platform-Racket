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
  "./BasicGeographicMapCellPositionFactory.rkt")
(lazy-require ["../../../../../../org/allbinary/graphics/CellPosition.rkt" (CellPosition.jm_toStringColRow_2)])
(lazy-require ["./GeographicMapCellPositionFactory.rkt" (GeographicMapCellPositionFactory.jm_getHashtable_0)])
(provide (all-defined-out))
(provide (all-from-out "./BasicGeographicMapCellPositionFactory.rkt"))

(define CachingGeographicMapCellPositionFactory%
  (class BasicGeographicMapCellPositionFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.CachingGeographicMapCellPositionFactory")
    (define/override (jm_createInstance_4 _i_column _i_row _width _height)
    (let ([_hashtable JR.null][_cellPositionKey JR.null][_cellPositionCanBeNull JR.null])
      (let/ec jreturn
        (set! _hashtable (GeographicMapCellPositionFactory.jm_getHashtable_0))
        (set! _cellPositionKey (CellPosition.jm_toStringColRow_2 _i_column _i_row))
        (set! _cellPositionCanBeNull (JR.send _hashtable jm_get_1 _cellPositionKey))
        (when (JR.null? _cellPositionCanBeNull)
            (begin
            (set! _cellPositionCanBeNull (JR.send (JR.get-field f_geographicMapCellPositionFactoryInterface this) jm_getInstance_7 (JR.get-field f_geographicMapInterface this) _i_column _i_row (JR.send this jm_getColumns_0) (JR.send this jm_getRows_0) _width _height))
            (vector-set! (vector-ref (JR.get-field f_geographicMapCellPositionArray this) _i_row) _i_column _cellPositionCanBeNull)
            (JR.send _hashtable jm_put_2 _cellPositionKey _cellPositionCanBeNull)))
        (jreturn _cellPositionCanBeNull))))))
(define (CachingGeographicMapCellPositionFactory.jclassValue) CachingGeographicMapCellPositionFactory%)
(JR.registerType "CachingGeographicMapCellPositionFactory" CachingGeographicMapCellPositionFactory%)

(JR.registerClass! CachingGeographicMapCellPositionFactory% BasicGeographicMapCellPositionFactory% #f)

(define (CachingGeographicMapCellPositionFactory.jinit_1 this _geographicMapInterface)
  (BasicGeographicMapCellPositionFactory.jinit_1 this _geographicMapInterface)
    (let ()
      (let/ec jreturn
        (void))))
(define (CachingGeographicMapCellPositionFactory.jnew_1 _geographicMapInterface)
  (JR.clinitChain BasicGeographicMapCellPositionFactory%)
  (define this (new CachingGeographicMapCellPositionFactory% [jclass "CachingGeographicMapCellPositionFactory"]))
  (CachingGeographicMapCellPositionFactory.jinit_1 this _geographicMapInterface)
  this)



