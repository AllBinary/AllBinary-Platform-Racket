#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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

(define CurrentGeographicMapCellPositionInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.CurrentGeographicMapCellPositionInterface")
    (define/public (jm_getCurrentGeographicMapCellPosition_0)
      (raise (JR.newException "AbstractMethodError" "getCurrentGeographicMapCellPosition")))))
(define (CurrentGeographicMapCellPositionInterface.jclassValue) CurrentGeographicMapCellPositionInterface%)
(JR.registerType "CurrentGeographicMapCellPositionInterface" CurrentGeographicMapCellPositionInterface%)

(define (CurrentGeographicMapCellPositionInterface.jinit_0 this)
  (void))
(define (CurrentGeographicMapCellPositionInterface.jnew_0)
  (define this (new CurrentGeographicMapCellPositionInterface% [jclass "CurrentGeographicMapCellPositionInterface"]))
  (CurrentGeographicMapCellPositionInterface.jinit_0 this)
  this)



