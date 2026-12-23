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
  "../../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap.rkt"
  "../../../../../../../java/lang/Integer.rkt"
  "./RaceTrackGeographicMapInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap.rkt"))
(provide (all-from-out "./RaceTrackGeographicMapInterface.rkt"))

(define BaseRaceTrackGeographicMap%
  (class BasicGeographicMap%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap")
    (field [f_logUtil JR.null])
    (field [f_raceTrackInfo JR.null])
    (field [f_raceTrackData JR.null])
    (field [f_miniGeographicMap JR.null])
    (define/public (jm_getRaceTrackInfo_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_raceTrackInfo this)))))
    (define/public (jm_setRaceTrackInfo_1 _aRaceTrackInfo)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_raceTrackInfo this _aRaceTrackInfo))))
    (define/public (jm_setMiniBasicGeographicMap_1 _miniBasicGeographicMap)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_miniGeographicMap this _miniBasicGeographicMap))))
    (define/public (jm_getMiniBasicGeographicMap_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_miniGeographicMap this)))))
    (define/public (jm_getRaceTrackData_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_raceTrackData this)))))
    (define/public (jm_setRaceTrackData_1 _raceTrackData)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_raceTrackData this _raceTrackData))))
    (define/override (jm_getId_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getId_0)))))
    (define/override (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getName_0)))))
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
        (super jm_reset_0))))
    (define/override (jm_getAllBinaryTiledLayer_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getAllBinaryTiledLayer_0)))))
    (define/override (jm_getCellTypeFromMapCellTypeInt_1 _cellTypeId)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getCellTypeFromMapCellTypeInt_1 _cellTypeId)))))
    (define/override (jm_getCellTypeAt_1 _cellPosition)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getCellTypeAt_1 _cellPosition)))))
    (define/override (jm_getForegroundBasicColor_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getForegroundBasicColor_0)))))
    (define/override (jm_getBackgroundBasicColor_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getBackgroundBasicColor_0)))))))
(define (BaseRaceTrackGeographicMap.jclassValue) BaseRaceTrackGeographicMap%)
(JR.registerType "BaseRaceTrackGeographicMap" BaseRaceTrackGeographicMap%)

(JR.registerClass! BaseRaceTrackGeographicMap% BasicGeographicMap% #f)

(define (BaseRaceTrackGeographicMap.jinit_7 this _raceTrackInfo _raceTrackData _tiledLayer _miniGeographicMap _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory)
  (BasicGeographicMap.jinit_9 this (JR.send _raceTrackInfo jm_getId_0) (JR.send _raceTrackInfo jm_getName_0) (JR.send _raceTrackData jm_getCellTypeIdToGeographicMapCellTypeArray_0) _tiledLayer (JR.send _raceTrackInfo jm_getForegroundBasicColor_0) (JR.send _raceTrackInfo jm_getBackgroundBasicColor_0) _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    (let ([_miniTiledLayer JR.null][_error JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (void)
        (JR.set-field! f_raceTrackInfo this _raceTrackInfo)
        (JR.set-field! f_raceTrackData this _raceTrackData)
        (JR.set-field! f_miniGeographicMap this _miniGeographicMap)
        (set! _miniTiledLayer (JR.send (JR.get-field f_miniGeographicMap this) jm_getAllBinaryTiledLayer_0))
        (when (not (= (JR.send _miniTiledLayer jm_getColumns_0) (JR.send (JR.send this jm_getGeographicMapCellPositionFactory_0) jm_getColumns_0)))
            (begin
            (set! _error (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "RaceTrackMap has incorrect Mini Map columns: ") jm_appendint_1 (JR.send _miniTiledLayer jm_getColumns_0)) jm_append_1 " != ") jm_appendint_1 (JR.send (JR.send this jm_getGeographicMapCellPositionFactory_0) jm_getColumns_0)) jm_toString_0))
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_CONSTRUCTOR _commonStrings))
            (raise (JR.newException "Exception" _error))))
        (when (not (= (JR.send _miniTiledLayer jm_getRows_0) (JR.send (JR.send this jm_getGeographicMapCellPositionFactory_0) jm_getRows_0)))
            (begin
            (set! _error "RaceTrackMap has incorrect Mini Map rows")
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_CONSTRUCTOR _commonStrings))
            (raise (JR.newException "Exception" _error)))))))
(define (BaseRaceTrackGeographicMap.jnew_7 _raceTrackInfo _raceTrackData _tiledLayer _miniGeographicMap _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory)
  (JR.clinitChain BasicGeographicMap%)
  (define this (new BaseRaceTrackGeographicMap% [jclass "BaseRaceTrackGeographicMap"]))
  (BaseRaceTrackGeographicMap.jinit_7 this _raceTrackInfo _raceTrackData _tiledLayer _miniGeographicMap _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory)
  this)



