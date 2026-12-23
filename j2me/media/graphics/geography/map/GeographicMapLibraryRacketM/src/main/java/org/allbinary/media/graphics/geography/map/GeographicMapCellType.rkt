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
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["./GeographicMapCellTypeFactory.rkt" (GeographicMapCellTypeFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define GeographicMapCellType%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.GeographicMapCellType")
    (field [f_logUtil JR.null])
    (field [f_type 0])
    (define/public (jm_getType_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_type this)))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.toString (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 (JR.get-field f_type this)))))))))
(define (GeographicMapCellType.jclassValue) GeographicMapCellType%)
(JR.registerType "GeographicMapCellType" GeographicMapCellType%)

(define GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY 'jnone)
(define (GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY)
  (when (eq? GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY 'jnone) (set! GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY (JR.newArray JR.null 0)))
  GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY)
(define (GeographicMapCellType.jsetstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY value) (set! GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY value))

(define GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE 'jnone)
(define (GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE)
  (when (eq? GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE 'jnone) (set! GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE (GeographicMapCellType.jnew_2 (Integer.jstatic_MIN_VALUE) 0)))
  GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE)
(define (GeographicMapCellType.jsetstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE value) (set! GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE value))

(define (GeographicMapCellType.jinit_2 this _type _reset)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ([_geographicMapCellTypeFactory JR.null][_geographicMapCellTypeArray JR.null])
      (let/ec jreturn
        (JR.set-field! f_type this _type)
        (when (not (= _type (Integer.jstatic_MIN_VALUE)))
            (begin
            (set! _geographicMapCellTypeFactory (GeographicMapCellTypeFactory.jm_getInstance_0))
            (set! _geographicMapCellTypeArray (JR.send _geographicMapCellTypeFactory jm_getGeographicMapCellTypeArray_0))
            (if (or (JR.null? (vector-ref _geographicMapCellTypeArray _type)) (= _reset 1))
                (begin
                (vector-set! _geographicMapCellTypeArray _type this))
                (begin
                (when (not (= _reset (JR.i32 (- 1))))
                    (begin
                    (raise (JR.newException "RuntimeException")))))))))))
(define (GeographicMapCellType.jnew_2 _type _reset)
  (define this (new GeographicMapCellType% [jclass "GeographicMapCellType"]))
  (GeographicMapCellType.jinit_2 this _type _reset)
  this)



