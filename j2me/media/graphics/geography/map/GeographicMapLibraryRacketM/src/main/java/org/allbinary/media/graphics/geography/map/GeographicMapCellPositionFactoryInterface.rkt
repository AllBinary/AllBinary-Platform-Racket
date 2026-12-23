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
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GeographicMapCellPositionFactoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface")
    (define/public (jm_getInstance_7 _geographicMapInterface _i_column _i_row _columns _rows _width _height)
      (raise (JR.newException "AbstractMethodError" "getInstance")))))
(define (GeographicMapCellPositionFactoryInterface.jclassValue) GeographicMapCellPositionFactoryInterface%)
(JR.registerType "GeographicMapCellPositionFactoryInterface" GeographicMapCellPositionFactoryInterface%)

(define (GeographicMapCellPositionFactoryInterface.jinit_0 this)
  (void))
(define (GeographicMapCellPositionFactoryInterface.jnew_0)
  (define this (new GeographicMapCellPositionFactoryInterface% [jclass "GeographicMapCellPositionFactoryInterface"]))
  (GeographicMapCellPositionFactoryInterface.jinit_0 this)
  this)



