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
;; package org.allbinary.media.graphics.geography.map.topview

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.rkt" (GeographicMapCellTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellType.rkt" (RaceTrackGeographicMapCellType.jnew_4)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/util/BasicArrayListS.rkt" (BasicArrayListS.jnew_1)])
(provide (all-defined-out))

(define BasicTopViewGeographicMapCellType%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellType")
    (field [f_logUtil JR.null])
    (field [f_name JR.null])
    (field [f_cost 0])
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
        (jreturn #f))))
    (define/public (jm_getTypes_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_types this)))))
    (define/override (jm_toString_0)
    (let ([_stringMaker JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _stringMaker (StringMaker.jnew_0))
        (set! _size (JR.length (JR.get-field f_types this)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send (JR.send _stringMaker jm_appendint_1 (vector-ref (JR.get-field f_types this) _index)) jm_append_1 (JR.get-field f_COMMA (CommonSeps.jm_getInstance_0))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (JR.send _stringMaker jm_toString_0)))))))
(define (BasicTopViewGeographicMapCellType.jclassValue) BasicTopViewGeographicMapCellType%)
(JR.registerType "BasicTopViewGeographicMapCellType" BasicTopViewGeographicMapCellType%)

(define (BasicTopViewGeographicMapCellType.jinit_3 this _name _types _cost)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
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
            (if (JR.null? (vector-ref (JR.send (GeographicMapCellTypeFactory.jm_getInstance_0) jm_getGeographicMapCellTypeArray_0) _type))
                (begin
                (RaceTrackGeographicMapCellType.jnew_4 _name _type _cost 0))
                (begin
                (void)))
            (vector-set! _typeArray _index _type))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.set-field! f_name this _name)
        (JR.set-field! f_cost this _cost)
        (JR.set-field! f_types this _typeArray))))
(define (BasicTopViewGeographicMapCellType.jnew_3 _name _types _cost)
  (define this (new BasicTopViewGeographicMapCellType% [jclass "BasicTopViewGeographicMapCellType"]))
  (BasicTopViewGeographicMapCellType.jinit_3 this _name _types _cost)
  this)

(define (BasicTopViewGeographicMapCellType.jm_createType_3 _name _type _cost)
    (let ([_types JR.null])
      (let/ec jreturn
        (set! _types (BasicArrayListS.jnew_1 1))
        (JR.send _types jm_add_1 _type)
        (jreturn (BasicTopViewGeographicMapCellType.jnew_3 _name _types _cost)))))



