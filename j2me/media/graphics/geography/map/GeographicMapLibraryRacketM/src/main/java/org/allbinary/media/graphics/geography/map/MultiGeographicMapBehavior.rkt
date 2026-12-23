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
;; package org.allbinary.media.graphics.geography.map

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["./GeographicMapCellType.rkt" (GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE)])
(provide (all-defined-out))

(define MultiGeographicMapBehavior%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.MultiGeographicMapBehavior")
    (define/public (jm_getCellTypeAt_3 _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition)
    (let ([_size JR.null][_cellType JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.length _geographicMapInterfaceArray))
        (set! _cellType (GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE))
        (begin
            (set! _index _size)
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (set! _cellType (JR.send (vector-ref _geographicMapInterfaceArray _index) jm_getCellTypeAt_1 _geographicMapCellPosition))
            (vector-set! _geographicMapCellTypeArray _index _cellType)) (jloop)))))
        (jreturn _geographicMapCellTypeArray))))))
(define (MultiGeographicMapBehavior.jclassValue) MultiGeographicMapBehavior%)
(JR.registerType "MultiGeographicMapBehavior" MultiGeographicMapBehavior%)

(define (MultiGeographicMapBehavior.jinit_0 this)
  (void))
(define (MultiGeographicMapBehavior.jnew_0)
  (define this (new MultiGeographicMapBehavior% [jclass "MultiGeographicMapBehavior"]))
  (MultiGeographicMapBehavior.jinit_0 this)
  this)



