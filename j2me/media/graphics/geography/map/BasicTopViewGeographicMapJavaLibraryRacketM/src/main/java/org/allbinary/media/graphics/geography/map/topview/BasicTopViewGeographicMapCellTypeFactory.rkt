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
;; package org.allbinary.media.graphics.geography.map.topview

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.rkt")
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellType.rkt" (RaceTrackGeographicMapCellType.jnew_4)])
(lazy-require ["../../../../../../../org/allbinary/util/HashtableUtil.rkt" (HashtableUtil.jm_getInstance_0)])
(lazy-require ["./BasicTopViewGeographicMapCellType.rkt" (BasicTopViewGeographicMapCellType.jnew_3 BasicTopViewGeographicMapCellType.jm_createType_3)])
(lazy-require ["./BasicTopViewGeographicMapStrings.rkt" (BasicTopViewGeographicMapStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.rkt"))

(define BasicTopViewGeographicMapCellTypeFactory%
  (class GeographicMapCellTypeFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellTypeFactory")
    (field [f_BLOCK_CELL_TYPE JR.null])
    (field [f_OFF_MAP_CELL_TYPE JR.null])
    (field [f_FLOOR_CELL_TYPE JR.null])
    (field [f_DOOR_CELL_TYPE JR.null])
    (field [f_STAIRS_UP_CELL_TYPE JR.null])
    (field [f_STAIRS_DOWN_CELL_TYPE JR.null])
    (field [f_OTHER_CELL_TYPE JR.null])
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
        (jreturn (vector-ref (JR.send (JR.get-field f_FLOOR_CELL_TYPE this) jm_getTypes_0) 0)))))
    (define/override (jm_isPath_1 _cellType)
    (let ()
      (let/ec jreturn
        (when (JR.send (JR.get-field f_FLOOR_CELL_TYPE this) jm_isType_1 _cellType)
            (begin
            (jreturn #t)))
        (jreturn #f))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "key: WALL/BLOCK_CELL_TYPE: ") jm_append_1 (JR.send (JR.get-field f_BLOCK_CELL_TYPE this) jm_toString_0)) jm_append_1 "key: FLOOR_CELL_TYPE: ") jm_append_1 (JR.send (JR.get-field f_FLOOR_CELL_TYPE this) jm_toString_0)) jm_append_1 "key: OTHER_CELL_TYPE: ") jm_append_1 (JR.send (JR.get-field f_OTHER_CELL_TYPE this) jm_toString_0)) jm_append_1 "key: OFF_MAP_CELL_TYPE: ") jm_append_1 (JR.send (JR.get-field f_OFF_MAP_CELL_TYPE this) jm_toString_0)) jm_append_1 "key: DOOR_CELL_TYPE: ") jm_append_1 (JR.send (JR.get-field f_DOOR_CELL_TYPE this) jm_toString_0)) jm_append_1 "key: STAIRS_DOWN_CELL_TYPE: ") jm_append_1 (JR.send (JR.get-field f_STAIRS_DOWN_CELL_TYPE this) jm_toString_0)) jm_append_1 "key: STAIRS_UP_CELL_TYPE: ") jm_append_1 (JR.send (JR.get-field f_STAIRS_UP_CELL_TYPE this) jm_toString_0)) jm_toString_0)))))))
(define (BasicTopViewGeographicMapCellTypeFactory.jclassValue) BasicTopViewGeographicMapCellTypeFactory%)
(JR.registerType "BasicTopViewGeographicMapCellTypeFactory" BasicTopViewGeographicMapCellTypeFactory%)

(JR.registerClass! BasicTopViewGeographicMapCellTypeFactory% GeographicMapCellTypeFactory% #f)

(define (BasicTopViewGeographicMapCellTypeFactory.jinit_2 this _tileTypeToTileIdsMap _maxTileId)
  (GeographicMapCellTypeFactory.jinit_0 this)
    
    
    
    
    
    
    
    
    (let ([_commonStrings JR.null][_basicTopViewGeographicMapStrings JR.null][_geographicMapCellTypeFactory JR.null][_geographicMapCellTypeArray JR.null][_type JR.null][_BLOCK_CELL_TYPE JR.null][_OFF_MAP_CELL_TYPE JR.null][_FLOOR_CELL_TYPE JR.null][_DOOR_CELL_TYPE JR.null][_STAIRS_UP_CELL_TYPE JR.null][_STAIRS_DOWN_CELL_TYPE JR.null][_OTHER_CELL_TYPE JR.null][_keyArray JR.null][_size JR.null][_idsWithTypeList JR.null][_key JR.null][_basicPlatormGeographicMapCellType JR.null][_index JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START _commonStrings) this (JR.get-field f_CONSTRUCTOR _commonStrings))
        (JR.set-field! f_maxTileId this _maxTileId)
        (set! _basicTopViewGeographicMapStrings (BasicTopViewGeographicMapStrings.jm_getInstance_0))
        (set! _geographicMapCellTypeFactory (GeographicMapCellTypeFactory.jm_getInstance_0))
        (set! _geographicMapCellTypeArray (JR.send _geographicMapCellTypeFactory jm_getGeographicMapCellTypeArray_0))
        (set! _type 0)
        (if (JR.null? (vector-ref _geographicMapCellTypeArray _type))
            (begin
            (RaceTrackGeographicMapCellType.jnew_4 (JR.get-field f_UNKNOWN (CommonStrings.jm_getInstance_0)) _type 999 0))
            (begin
            (void)))
        (set! _BLOCK_CELL_TYPE (BasicTopViewGeographicMapCellType.jm_createType_3 (JR.get-field f_DEFAULT _basicTopViewGeographicMapStrings) 1 1))
        (set! _OFF_MAP_CELL_TYPE _BLOCK_CELL_TYPE)
        (set! _FLOOR_CELL_TYPE _BLOCK_CELL_TYPE)
        (set! _DOOR_CELL_TYPE _BLOCK_CELL_TYPE)
        (set! _STAIRS_UP_CELL_TYPE _BLOCK_CELL_TYPE)
        (set! _STAIRS_DOWN_CELL_TYPE _BLOCK_CELL_TYPE)
        (set! _OTHER_CELL_TYPE _BLOCK_CELL_TYPE)
        (set! _keyArray (JR.send (HashtableUtil.jm_getInstance_0) jm_getKeysAsArray_1 _tileTypeToTileIdsMap))
        (set! _size (JR.length _keyArray))
        (set! _idsWithTypeList JR.null)
        (set! _key JR.null)
        (set! _basicPlatormGeographicMapCellType JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _key (vector-ref _keyArray _index))
            (set! _idsWithTypeList (JR.send _tileTypeToTileIdsMap jm_get_1 _key))
            (if (equal? _key (JR.get-field f_WALL _basicTopViewGeographicMapStrings))
                (begin
                (set! _basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType.jnew_3 (JR.get-field f_WALL _basicTopViewGeographicMapStrings) _idsWithTypeList 1000))
                (set! _BLOCK_CELL_TYPE _basicPlatormGeographicMapCellType))
                (if (equal? _key (JR.get-field f_OFF_MAP _basicTopViewGeographicMapStrings))
                (begin
                (set! _basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType.jnew_3 (JR.get-field f_OFF_MAP _basicTopViewGeographicMapStrings) _idsWithTypeList 1001))
                (set! _OFF_MAP_CELL_TYPE _basicPlatormGeographicMapCellType))
                (if (equal? _key (JR.get-field f_FLOOR _basicTopViewGeographicMapStrings))
                (begin
                (set! _basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType.jnew_3 (JR.get-field f_FLOOR _basicTopViewGeographicMapStrings) _idsWithTypeList 1))
                (set! _FLOOR_CELL_TYPE _basicPlatormGeographicMapCellType))
                (if (equal? _key (JR.get-field f_DOOR _basicTopViewGeographicMapStrings))
                (begin
                (set! _basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType.jnew_3 (JR.get-field f_DOOR _basicTopViewGeographicMapStrings) _idsWithTypeList 1))
                (set! _DOOR_CELL_TYPE _basicPlatormGeographicMapCellType))
                (if (equal? _key (JR.get-field f_STAIRS_UP _basicTopViewGeographicMapStrings))
                (begin
                (set! _basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType.jnew_3 (JR.get-field f_STAIRS_UP _basicTopViewGeographicMapStrings) _idsWithTypeList 1))
                (set! _STAIRS_UP_CELL_TYPE _basicPlatormGeographicMapCellType))
                (if (equal? _key (JR.get-field f_STAIRS_DOWN _basicTopViewGeographicMapStrings))
                (begin
                (set! _basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType.jnew_3 (JR.get-field f_STAIRS_DOWN _basicTopViewGeographicMapStrings) _idsWithTypeList 1))
                (set! _STAIRS_DOWN_CELL_TYPE _basicPlatormGeographicMapCellType))
                (when (equal? _key (JR.get-field f_OTHER _basicTopViewGeographicMapStrings))
                (begin
                (set! _basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType.jnew_3 (JR.get-field f_OTHER _basicTopViewGeographicMapStrings) _idsWithTypeList 1))
                (set! _OTHER_CELL_TYPE _basicPlatormGeographicMapCellType))))))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.set-field! f_BLOCK_CELL_TYPE this _BLOCK_CELL_TYPE)
        (JR.set-field! f_OFF_MAP_CELL_TYPE this _OFF_MAP_CELL_TYPE)
        (JR.set-field! f_FLOOR_CELL_TYPE this _FLOOR_CELL_TYPE)
        (JR.set-field! f_DOOR_CELL_TYPE this _DOOR_CELL_TYPE)
        (JR.set-field! f_STAIRS_UP_CELL_TYPE this _STAIRS_UP_CELL_TYPE)
        (JR.set-field! f_STAIRS_DOWN_CELL_TYPE this _STAIRS_DOWN_CELL_TYPE)
        (JR.set-field! f_OTHER_CELL_TYPE this _OTHER_CELL_TYPE)
        (set! _type (JR.i32 (- (JR.get-field f_maxTileId this) 1)))
        (if (JR.null? (vector-ref _geographicMapCellTypeArray _type))
            (begin
            (RaceTrackGeographicMapCellType.jnew_4 (JR.get-field f_START _commonStrings) _type 1 0))
            (begin
            (void)))
        (set! _type (JR.i32 (- (JR.get-field f_maxTileId this) 2)))
        (if (JR.null? (vector-ref _geographicMapCellTypeArray _type))
            (begin
            (RaceTrackGeographicMapCellType.jnew_4 (JR.get-field f_START _commonStrings) _type 1 0))
            (begin
            (void))))))
(define (BasicTopViewGeographicMapCellTypeFactory.jnew_2 _tileTypeToTileIdsMap _maxTileId)
  (JR.clinitChain GeographicMapCellTypeFactory%)
  (define this (new BasicTopViewGeographicMapCellTypeFactory% [jclass "BasicTopViewGeographicMapCellTypeFactory"]))
  (BasicTopViewGeographicMapCellTypeFactory.jinit_2 this _tileTypeToTileIdsMap _maxTileId)
  this)



