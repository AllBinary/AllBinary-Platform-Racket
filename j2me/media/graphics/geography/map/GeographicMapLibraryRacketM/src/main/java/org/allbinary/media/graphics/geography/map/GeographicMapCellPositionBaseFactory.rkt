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
(lazy-require ["./BasicGeographicMapCellPositionFactory.rkt" (BasicGeographicMapCellPositionFactory.jnew_1)])
(provide (all-defined-out))

(define GeographicMapCellPositionBaseFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory")
    (define/public (jm_getInstance_1 _geographicMapInterface)
    (let ()
      (let/ec jreturn
        (jreturn (BasicGeographicMapCellPositionFactory.jnew_1 _geographicMapInterface)))))))
(define (GeographicMapCellPositionBaseFactory.jclassValue) GeographicMapCellPositionBaseFactory%)
(JR.registerType "GeographicMapCellPositionBaseFactory" GeographicMapCellPositionBaseFactory%)

(define (GeographicMapCellPositionBaseFactory.jinit_0 this)
  (void))
(define (GeographicMapCellPositionBaseFactory.jnew_0)
  (define this (new GeographicMapCellPositionBaseFactory% [jclass "GeographicMapCellPositionBaseFactory"]))
  (GeographicMapCellPositionBaseFactory.jinit_0 this)
  this)



