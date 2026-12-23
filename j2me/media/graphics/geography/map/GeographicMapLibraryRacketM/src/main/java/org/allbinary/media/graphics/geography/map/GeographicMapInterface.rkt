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
(provide (all-defined-out))

(define GeographicMapInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.GeographicMapInterface")
    (define/public (jm_getId_0)
      (raise (JR.newException "AbstractMethodError" "getId")))
    (define/public (jm_getName_0)
      (raise (JR.newException "AbstractMethodError" "getName")))
    (define/public (jm_reset_0)
      (raise (JR.newException "AbstractMethodError" "reset")))
    (define/public (jm_getAllBinaryTiledLayer_0)
      (raise (JR.newException "AbstractMethodError" "getAllBinaryTiledLayer")))
    (define/public (jm_getCellPositionsAt_3 _layer _currentCellPositionArray _cellPositionArray)
      (raise (JR.newException "AbstractMethodError" "getCellPositionsAt")))
    (define/public (jm_getCellPositionAtXY_2 _x _y)
      (raise (JR.newException "AbstractMethodError" "getCellPositionAtXY")))
    (define/public (jm_getCellPositionAtXYNoThrow_2 _x _y)
      (raise (JR.newException "AbstractMethodError" "getCellPositionAtXYNoThrow")))
    (define/public (jm_getCellTypeFromMapCellTypeInt_1 _cellTypeId)
      (raise (JR.newException "AbstractMethodError" "getCellTypeFromMapCellTypeInt")))
    (define/public (jm_getCellTypeAtXY_2 _x _y)
      (raise (JR.newException "AbstractMethodError" "getCellTypeAtXY")))
    (define/public (jm_getCellTypeAt_1 _geographicMapCellPosition)
      (raise (JR.newException "AbstractMethodError" "getCellTypeAt")))
    (define/public (jm_getGeographicMapCellPositionFactory_0)
      (raise (JR.newException "AbstractMethodError" "getGeographicMapCellPositionFactory")))
    (define/public (jm_getGeographicMapCellPositionFactoryInterface_0)
      (raise (JR.newException "AbstractMethodError" "getGeographicMapCellPositionFactoryInterface")))
    (define/public (jm_getForegroundBasicColor_0)
      (raise (JR.newException "AbstractMethodError" "getForegroundBasicColor")))
    (define/public (jm_getBackgroundBasicColor_0)
      (raise (JR.newException "AbstractMethodError" "getBackgroundBasicColor")))))
(define (GeographicMapInterface.jclassValue) GeographicMapInterface%)
(JR.registerType "GeographicMapInterface" GeographicMapInterface%)

(define (GeographicMapInterface.jinit_0 this)
  (void))
(define (GeographicMapInterface.jnew_0)
  (define this (new GeographicMapInterface% [jclass "GeographicMapInterface"]))
  (GeographicMapInterface.jinit_0 this)
  this)



