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

(define GeographicMapCompositeInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface")
    (define/public (jm_geographicMapCellTypeArray_0)
      (raise (JR.newException "AbstractMethodError" "geographicMapCellTypeArray")))
    (define/public (jm_getGeographicMapInterface_0)
      (raise (JR.newException "AbstractMethodError" "getGeographicMapInterface")))
    (define/public (jm_setGeographicMapInterface_1 _geographicMapInterface)
      (raise (JR.newException "AbstractMethodError" "setGeographicMapInterface")))))
(define (GeographicMapCompositeInterface.jclassValue) GeographicMapCompositeInterface%)
(JR.registerType "GeographicMapCompositeInterface" GeographicMapCompositeInterface%)

(define (GeographicMapCompositeInterface.jinit_0 this)
  (void))
(define (GeographicMapCompositeInterface.jnew_0)
  (define this (new GeographicMapCompositeInterface% [jclass "GeographicMapCompositeInterface"]))
  (GeographicMapCompositeInterface.jinit_0 this)
  this)



