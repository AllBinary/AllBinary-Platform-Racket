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
;; package org.allbinary.media.graphics.geography.map.platform

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/util/Enumeration.rkt"
  "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.rkt")
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType.rkt" (GeographicMapCellType.jnew_2)])
(lazy-require ["../../../../../../../org/allbinary/util/EnumerationUtil.rkt" (EnumerationUtil.jm_getInstance_0)])
(lazy-require ["./BasicPlatormGeographicMapCellType.rkt" (BasicPlatormGeographicMapCellType.jnew_1 BasicPlatormGeographicMapCellType.jm_createType_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.rkt"))

(define BasicPlatormGeographicMapCellTypeFactory%
  (class GeographicMapCellTypeFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.platform.BasicPlatormGeographicMapCellTypeFactory")
    (field [f_enumerationUtil JR.null])
    (field [f_BLOCK_CELL_TYPE JR.null])
    (field [f_JUMP_THRU_CELL_TYPE JR.null])
    (field [f_LADDER_CELL_TYPE JR.null])
    (field [f_maxTileId 0])
    (define/override (jm_getStartType_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (- (JR.get-field f_maxTileId this) 1))))))
    (define/override (jm_getEndType_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (- (JR.get-field f_maxTileId this) 2))))))
    (define/override (jm_getEmptyType_0)
    (let ()
      (let/ec jreturn
        (jreturn 0))))
    (define/override (jm_isPath_1 _cellType)
    (let ()
      (let/ec jreturn
        (when (= (JR.send _cellType jm_getType_0) 0)
            (begin
            (jreturn #t)))
        (jreturn #f))))))
(define (BasicPlatormGeographicMapCellTypeFactory.jclassValue) BasicPlatormGeographicMapCellTypeFactory%)
(JR.registerType "BasicPlatormGeographicMapCellTypeFactory" BasicPlatormGeographicMapCellTypeFactory%)

(JR.registerClass! BasicPlatormGeographicMapCellTypeFactory% GeographicMapCellTypeFactory% #f)

(define (BasicPlatormGeographicMapCellTypeFactory.jinit_2 this _tileTypeToTileIdsMap _maxTileId)
  (GeographicMapCellTypeFactory.jinit_0 this)
    (set-field! f_enumerationUtil this (EnumerationUtil.jm_getInstance_0))
    
    
    
    
    (let ([_commonStrings JR.null][_BLOCK_CELL_TYPE JR.null][_JUMP_THRU_CELL_TYPE JR.null][_LADDER_CELL_TYPE JR.null][_PLATFORM JR.null][_JUMP_TRHU JR.null][_LADDER JR.null][_enumeration JR.null][_idsWithTypeList JR.null][_key JR.null][_basicPlatormGeographicMapCellType JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START _commonStrings) this (JR.get-field f_INIT _commonStrings))
        (JR.set-field! f_maxTileId this _maxTileId)
        (GeographicMapCellType.jnew_2 0 0)
        (set! _BLOCK_CELL_TYPE (BasicPlatormGeographicMapCellType.jm_createType_1 1))
        (set! _JUMP_THRU_CELL_TYPE _BLOCK_CELL_TYPE)
        (set! _LADDER_CELL_TYPE _BLOCK_CELL_TYPE)
        (set! _PLATFORM "Platform")
        (set! _JUMP_TRHU "JumpThru")
        (set! _LADDER "Ladder")
        (set! _enumeration (JR.send _tileTypeToTileIdsMap jm_keys_0))
        (set! _idsWithTypeList JR.null)
        (set! _key JR.null)
        (set! _basicPlatormGeographicMapCellType JR.null)
        (let/ec jbreak (let jloop () (when (JR.send (JR.get-field f_enumerationUtil this) jm_hasMoreElements_1 _enumeration)
                (let/ec jcontinue
            (set! _key (JR.send (JR.get-field f_enumerationUtil this) jm_nextElement_1 _enumeration))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 _key this (JR.get-field f_INIT _commonStrings))
            (set! _idsWithTypeList (JR.send _tileTypeToTileIdsMap jm_get_1 _key))
            (set! _basicPlatormGeographicMapCellType (BasicPlatormGeographicMapCellType.jnew_1 _idsWithTypeList))
            (when (equal? _key _PLATFORM)
                (begin
                (set! _BLOCK_CELL_TYPE _basicPlatormGeographicMapCellType)))
            (when (equal? _key _JUMP_TRHU)
                (begin
                (set! _JUMP_THRU_CELL_TYPE _basicPlatormGeographicMapCellType)))
            (when (equal? _key _LADDER)
                (begin
                (set! _LADDER_CELL_TYPE _basicPlatormGeographicMapCellType)))) (jloop))))
        (JR.set-field! f_BLOCK_CELL_TYPE this _BLOCK_CELL_TYPE)
        (JR.set-field! f_JUMP_THRU_CELL_TYPE this _JUMP_THRU_CELL_TYPE)
        (JR.set-field! f_LADDER_CELL_TYPE this _LADDER_CELL_TYPE)
        (GeographicMapCellType.jnew_2 (JR.i32 (- (JR.get-field f_maxTileId this) 1)) 0)
        (GeographicMapCellType.jnew_2 (JR.i32 (- (JR.get-field f_maxTileId this) 2)) 0))))
(define (BasicPlatormGeographicMapCellTypeFactory.jnew_2 _tileTypeToTileIdsMap _maxTileId)
  (JR.clinitChain GeographicMapCellTypeFactory%)
  (define this (new BasicPlatormGeographicMapCellTypeFactory% [jclass "BasicPlatormGeographicMapCellTypeFactory"]))
  (BasicPlatormGeographicMapCellTypeFactory.jinit_2 this _tileTypeToTileIdsMap _maxTileId)
  this)



