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
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define GeographicMapCellTypeFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory")
    (field [f_logUtil JR.null])
    (field [f_geographicMapCellTypeArray JR.null])
    (define/public (jm_get_1 _type)
    (let ()
      (let/ec jreturn
        (jreturn (vector-ref (JR.get-field f_geographicMapCellTypeArray this) _type)))))
    (define/public (jm_getGeographicMapCellTypeArray_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_geographicMapCellTypeArray this)))))
    (define/public (jm_getStartType_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getEndType_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_getEmptyType_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_isPath_1 _cellType)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (GeographicMapCellTypeFactory.jclassValue) GeographicMapCellTypeFactory%)
(JR.registerType "GeographicMapCellTypeFactory" GeographicMapCellTypeFactory%)

(define GeographicMapCellTypeFactory.jcell_instance 'jnone)
(define (GeographicMapCellTypeFactory.jstatic_instance)
  (when (eq? GeographicMapCellTypeFactory.jcell_instance 'jnone) (set! GeographicMapCellTypeFactory.jcell_instance (GeographicMapCellTypeFactory.jnew_0)))
  GeographicMapCellTypeFactory.jcell_instance)
(define (GeographicMapCellTypeFactory.jsetstatic_instance value) (set! GeographicMapCellTypeFactory.jcell_instance value))

(define (GeographicMapCellTypeFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_geographicMapCellTypeArray this (JR.newArray JR.null 512))
  (void))
(define (GeographicMapCellTypeFactory.jnew_0)
  (define this (new GeographicMapCellTypeFactory% [jclass "GeographicMapCellTypeFactory"]))
  (GeographicMapCellTypeFactory.jinit_0 this)
  this)

(define (GeographicMapCellTypeFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GeographicMapCellTypeFactory.jstatic_instance)))))



