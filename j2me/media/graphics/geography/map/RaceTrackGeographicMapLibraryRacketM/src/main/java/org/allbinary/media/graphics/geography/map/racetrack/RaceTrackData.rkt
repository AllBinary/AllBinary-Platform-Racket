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
;; package org.allbinary.media.graphics.geography.map.racetrack

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../../../javax/microedition/lcdui/NullImage.rkt" (NullImage.jstatic_NULL_IMAGE)])
(lazy-require ["../../../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define RaceTrackData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData")
    (field [f_tileSetImage JR.null])
    (field [f_miniTileSetImage JR.null])
    (field [f_cellWidth 0])
    (field [f_cellHeight 0])
    (field [f_miniCellWidth 0])
    (field [f_miniCellHeight 0])
    (field [f_mapArray JR.null])
    (field [f_cellTypeIdToGeographicMapCellTypeArray JR.null])
    (field [f_NO_OVER_PASSES_ARRAY JR.null])
    (field [f_overPassGeographicMapCellPositionArray JR.null])
    (field [f_id JR.null])
    (define/public (jm_setMapArray_1 _mapArray)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_mapArray this _mapArray))))
    (define/public (jm_getMapArray_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_mapArray this)))))
    (define/public (jm_setCellTypeIdToGeographicMapCellTypeArray_1 _cellTypeIdToGeographicMapCellTypeArray)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_cellTypeIdToGeographicMapCellTypeArray this _cellTypeIdToGeographicMapCellTypeArray))))
    (define/public (jm_getCellTypeIdToGeographicMapCellTypeArray_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_cellTypeIdToGeographicMapCellTypeArray this)))))
    (define/public (jm_setCellWidth_1 _cellWidth)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_cellWidth this _cellWidth))))
    (define/public (jm_getCellWidth_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_cellWidth this)))))
    (define/public (jm_setCellHeight_1 _cellHeight)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_cellHeight this _cellHeight))))
    (define/public (jm_getCellHeight_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_cellHeight this)))))
    (define/public (jm_getOverPassGeographicMapCellPositionArray_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_overPassGeographicMapCellPositionArray this)))))
    (define/public (jm_setOverPassGeographicMapCellPositionArray_1 _overPassGeographicMapCellPositionArray)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_overPassGeographicMapCellPositionArray this _overPassGeographicMapCellPositionArray))))
    (define/public (jm_getTileSetImage_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_tileSetImage this)))))
    (define/public (jm_setTileSetImage_1 _tileSetImage)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_tileSetImage this _tileSetImage))))
    (define/public (jm_getMiniTileSetImage_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_miniTileSetImage this)))))
    (define/public (jm_setMiniTileSetImage_1 _miniTileSetImage)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_miniTileSetImage this _miniTileSetImage))))
    (define/public (jm_getMiniCellWidth_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_miniCellWidth this)))))
    (define/public (jm_setMiniCellWidth_1 _miniCellWidth)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_miniCellWidth this _miniCellWidth))))
    (define/public (jm_getMiniCellHeight_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_miniCellHeight this)))))
    (define/public (jm_setMiniCellHeight_1 _miniCellHeight)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_miniCellHeight this _miniCellHeight))))
    (define/public (jm_setId_1 _id)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_id this _id))))
    (define/public (jm_getId_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_id this)))))))
(define (RaceTrackData.jclassValue) RaceTrackData%)
(JR.registerType "RaceTrackData" RaceTrackData%)

(define (RaceTrackData.jinit_7 this _id _cellWidth _cellHeight _miniCellWidth _miniCellHeight _cellTypeIdToGeographicMapCellTypeArray _mapArray)
    (set-field! f_tileSetImage this (NullImage.jstatic_NULL_IMAGE))
    (set-field! f_miniTileSetImage this (NullImage.jstatic_NULL_IMAGE))
    (set-field! f_cellWidth this 0)
    (set-field! f_cellHeight this 0)
    (set-field! f_miniCellWidth this 0)
    (set-field! f_miniCellHeight this 0)
    (set-field! f_mapArray this (JR.get-field f_NULL_INT_ARRAY_ARRAY (NullUtil.jm_getInstance_0)))
    (set-field! f_cellTypeIdToGeographicMapCellTypeArray this (JR.get-field f_NULL_INT_ARRAY (NullUtil.jm_getInstance_0)))
    (set-field! f_NO_OVER_PASSES_ARRAY this (JR.newArray JR.null 0))
    (set-field! f_overPassGeographicMapCellPositionArray this (JR.get-field f_NO_OVER_PASSES_ARRAY this))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_id this _id)
        (JR.set-field! f_cellWidth this _cellWidth)
        (JR.set-field! f_cellHeight this _cellHeight)
        (JR.set-field! f_miniCellWidth this _miniCellWidth)
        (JR.set-field! f_miniCellHeight this _miniCellHeight)
        (JR.set-field! f_mapArray this _mapArray)
        (JR.set-field! f_cellTypeIdToGeographicMapCellTypeArray this _cellTypeIdToGeographicMapCellTypeArray))))
(define (RaceTrackData.jnew_7 _id _cellWidth _cellHeight _miniCellWidth _miniCellHeight _cellTypeIdToGeographicMapCellTypeArray _mapArray)
  (define this (new RaceTrackData% [jclass "RaceTrackData"]))
  (RaceTrackData.jinit_7 this _id _cellWidth _cellHeight _miniCellWidth _miniCellHeight _cellTypeIdToGeographicMapCellTypeArray _mapArray)
  this)



