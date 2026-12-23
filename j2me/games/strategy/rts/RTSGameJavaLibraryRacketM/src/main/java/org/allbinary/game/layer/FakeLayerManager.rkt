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
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.rkt"
  "./AllBinaryGameLayerManager.rkt")
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap.rkt" (BasicGeographicMap.jstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY)])
(lazy-require ["../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType.rkt" (GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY)])
(provide (all-defined-out))
(provide (all-from-out "./AllBinaryGameLayerManager.rkt"))
(provide (all-from-out "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.rkt"))

(define FakeLayerManager%
  (class AllBinaryGameLayerManager%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.FakeLayerManager")
    (field [f_geographicMapInterfaceArray JR.null])
    (field [f_cachedGeographicMapCellTypes JR.null])
    (define/public (jm_getGeographicMapInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_geographicMapInterfaceArray this)))))
    (define/public (jm_setGeographicMapInterface_1 _geographicMapInterfaceArray)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_geographicMapInterfaceArray this _geographicMapInterfaceArray)
        (JR.set-field! f_cachedGeographicMapCellTypes this (JR.newArray JR.null (JR.length (JR.get-field f_geographicMapInterfaceArray this)))))))
    (define/public (jm_geographicMapCellTypeArray_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_cachedGeographicMapCellTypes this)))))))
(define (FakeLayerManager.jclassValue) FakeLayerManager%)
(JR.registerType "FakeLayerManager" FakeLayerManager%)

(JR.registerClass! FakeLayerManager% AllBinaryGameLayerManager% #f)

(define (FakeLayerManager.jinit_1 this _gameInfo)
  (AllBinaryGameLayerManager.jinit_3 this (JR.get-field f_BLACK (BasicColorFactory.jm_getInstance_0)) (JR.get-field f_WHITE (BasicColorFactory.jm_getInstance_0)) _gameInfo)
    (set-field! f_geographicMapInterfaceArray this (BasicGeographicMap.jstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY))
    (set-field! f_cachedGeographicMapCellTypes this (GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY))
    (let ()
      (let/ec jreturn
        (void))))
(define (FakeLayerManager.jnew_1 _gameInfo)
  (JR.clinitChain AllBinaryGameLayerManager%)
  (define this (new FakeLayerManager% [jclass "FakeLayerManager"]))
  (FakeLayerManager.jinit_1 this _gameInfo)
  this)



