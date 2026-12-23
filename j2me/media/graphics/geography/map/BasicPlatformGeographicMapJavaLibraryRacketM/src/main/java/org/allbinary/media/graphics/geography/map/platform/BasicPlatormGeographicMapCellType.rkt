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
;; package org.allbinary.media.graphics.geography.map.platform

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType.rkt" (GeographicMapCellType.jnew_2)])
(lazy-require ["../../../../../../../org/allbinary/util/BasicArrayListS.rkt" (BasicArrayListS.jnew_1)])
(provide (all-defined-out))

(define BasicPlatormGeographicMapCellType%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.platform.BasicPlatormGeographicMapCellType")
    (field [f_types JR.null])
    (define/public (jm_isType_1 _type)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_hasType_1 (JR.send _type jm_getType_0))))))
    (define/public (jm_hasType_1 _type)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.length (JR.get-field f_types this)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (when (= (vector-ref (JR.get-field f_types this) _index) _type)
                (begin
                (jreturn #t))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn #f))))))
(define (BasicPlatormGeographicMapCellType.jclassValue) BasicPlatormGeographicMapCellType%)
(JR.registerType "BasicPlatormGeographicMapCellType" BasicPlatormGeographicMapCellType%)

(define (BasicPlatormGeographicMapCellType.jinit_1 this _types)
    
    (let ([_size JR.null][_typeArray JR.null][_typeAsInteger JR.null][_type JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.send _types jm_size_0))
        (set! _typeArray (JR.newTypedArray #\I 0 _size))
        (set! _typeAsInteger JR.null)
        (set! _type 0)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _typeAsInteger (JR.send _types jm_get_1 _index))
            (set! _type (JR.i32 (JR.toIntegral _typeAsInteger)))
            (GeographicMapCellType.jnew_2 _type 0)
            (vector-set! _typeArray _index _type))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.set-field! f_types this _typeArray))))
(define (BasicPlatormGeographicMapCellType.jnew_1 _types)
  (define this (new BasicPlatormGeographicMapCellType% [jclass "BasicPlatormGeographicMapCellType"]))
  (BasicPlatormGeographicMapCellType.jinit_1 this _types)
  this)

(define (BasicPlatormGeographicMapCellType.jm_createType_1 _type)
    (let ([_types JR.null][_basicPlatormGeographicMapCellType JR.null])
      (let/ec jreturn
        (set! _types (BasicArrayListS.jnew_1 1))
        (JR.send _types jm_add_1 (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 _type))
        (set! _basicPlatormGeographicMapCellType (BasicPlatormGeographicMapCellType.jnew_1 _types))
        (jreturn _basicPlatormGeographicMapCellType))))



