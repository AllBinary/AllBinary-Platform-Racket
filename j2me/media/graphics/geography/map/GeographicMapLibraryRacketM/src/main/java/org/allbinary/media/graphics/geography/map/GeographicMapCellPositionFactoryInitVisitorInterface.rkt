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

(define GeographicMapCellPositionFactoryInitVisitorInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInitVisitorInterface")
    (define/public (jm_visit_2 _tiledLayer _cellPosition)
      (raise (JR.newException "AbstractMethodError" "visit")))))
(define (GeographicMapCellPositionFactoryInitVisitorInterface.jclassValue) GeographicMapCellPositionFactoryInitVisitorInterface%)
(JR.registerType "GeographicMapCellPositionFactoryInitVisitorInterface" GeographicMapCellPositionFactoryInitVisitorInterface%)

(define (GeographicMapCellPositionFactoryInitVisitorInterface.jinit_0 this)
  (void))
(define (GeographicMapCellPositionFactoryInitVisitorInterface.jnew_0)
  (define this (new GeographicMapCellPositionFactoryInitVisitorInterface% [jclass "GeographicMapCellPositionFactoryInitVisitorInterface"]))
  (GeographicMapCellPositionFactoryInitVisitorInterface.jinit_0 this)
  this)



