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
  "../../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./GeographicMapCellTypeFactory.rkt" (GeographicMapCellTypeFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define SimpleGeographicMap%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.SimpleGeographicMap")
    (field [f_commonStrings JR.null])
    (field [f_id JR.null])
    (field [f_name JR.null])
    (field [f_cellTypeIdToGeographicMapCellType JR.null])
    (field [f_tiledLayer JR.null])
    (field [f_foregroundBasicColor JR.null])
    (field [f_backgroundBasicColor JR.null])
    (field [f_geographicMapCellTypeFactory JR.null])
    (define/public (jm_getId_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_id this)))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getAllBinaryTiledLayer_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_tiledLayer this)))))
    (define/public (jm_getCellTypeAt_1 _cellPosition)
    (let ([_i_column JR.null][_i_row JR.null][_cellTypeId JR.null])
      (let/ec jreturn
        (set! _i_column (JR.send _cellPosition jm_getColumn_0))
        (set! _i_row (JR.send _cellPosition jm_getRow_0))
        (set! _cellTypeId (JR.send (JR.get-field f_tiledLayer this) jm_getCell_2 _i_column _i_row))
        (when (< _cellTypeId 0)
            (begin
            (set! _cellTypeId (JR.send (JR.get-field f_tiledLayer this) jm_getAnimatedTile_1 _cellTypeId))))
        (jreturn (JR.send (JR.get-field f_geographicMapCellTypeFactory this) jm_get_1 (vector-ref (JR.get-field f_cellTypeIdToGeographicMapCellType this) _cellTypeId))))))
    (define/public (jm_getCellTypeFromMapCellTypeInt_1 _cellTypeId)
    (let ()
      (let/ec jreturn
        (jreturn (vector-ref (JR.get-field f_cellTypeIdToGeographicMapCellType this) _cellTypeId)))))
    (define/public (jm_getForegroundBasicColor_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_foregroundBasicColor this)))))
    (define/public (jm_setForegroundBasicColor_1 _foregroundBasicColor)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_foregroundBasicColor this _foregroundBasicColor))))
    (define/public (jm_getBackgroundBasicColor_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_backgroundBasicColor this)))))
    (define/public (jm_setBackgroundBasicColor_1 _backgroundBasicColor)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_backgroundBasicColor this _backgroundBasicColor))))))
(define (SimpleGeographicMap.jclassValue) SimpleGeographicMap%)
(JR.registerType "SimpleGeographicMap" SimpleGeographicMap%)

(define (SimpleGeographicMap.jinit_6 this _id _name _cellTypeIdToGeographicMapCellType _tiledLayer _foregroundBasicColor _backgroundBasicColor)
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    
    (set-field! f_foregroundBasicColor this (JR.get-field f_NULL_COLOR (BasicColorFactory.jm_getInstance_0)))
    (set-field! f_backgroundBasicColor this (JR.get-field f_NULL_COLOR (BasicColorFactory.jm_getInstance_0)))
    (set-field! f_geographicMapCellTypeFactory this (GeographicMapCellTypeFactory.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_id this _id)
        (JR.set-field! f_name this _name)
        (JR.set-field! f_cellTypeIdToGeographicMapCellType this _cellTypeIdToGeographicMapCellType)
        (JR.set-field! f_tiledLayer this _tiledLayer)
        (JR.send this jm_setBackgroundBasicColor_1 _backgroundBasicColor)
        (JR.send this jm_setForegroundBasicColor_1 _foregroundBasicColor))))
(define (SimpleGeographicMap.jnew_6 _id _name _cellTypeIdToGeographicMapCellType _tiledLayer _foregroundBasicColor _backgroundBasicColor)
  (define this (new SimpleGeographicMap% [jclass "SimpleGeographicMap"]))
  (SimpleGeographicMap.jinit_6 this _id _name _cellTypeIdToGeographicMapCellType _tiledLayer _foregroundBasicColor _backgroundBasicColor)
  this)



