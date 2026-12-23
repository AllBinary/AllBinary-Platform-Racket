#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.media.graphics.geography.map

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GeographicMapCellPositionTrackingCompositeInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTrackingCompositeInterface")
    (define/public (jm_getGeographicMapCellPositionTracking_0)
      (raise (JR.newException "AbstractMethodError" "getGeographicMapCellPositionTracking")))))
(define (GeographicMapCellPositionTrackingCompositeInterface.jclassValue) GeographicMapCellPositionTrackingCompositeInterface%)
(JR.registerType "GeographicMapCellPositionTrackingCompositeInterface" GeographicMapCellPositionTrackingCompositeInterface%)

(define (GeographicMapCellPositionTrackingCompositeInterface.jinit_0 this)
  (void))
(define (GeographicMapCellPositionTrackingCompositeInterface.jnew_0)
  (define this (new GeographicMapCellPositionTrackingCompositeInterface% [jclass "GeographicMapCellPositionTrackingCompositeInterface"]))
  (GeographicMapCellPositionTrackingCompositeInterface.jinit_0 this)
  this)



