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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GeographicMapCellPositionAreaInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GeographicMapCellPositionAreaInterface")
    (define/public (jm_getNextSurroundingGeographicMapCellPosition_0)
      (raise (JR.newException "AbstractMethodError" "getNextSurroundingGeographicMapCellPosition")))
    (define/public (jm_getOccupyingGeographicMapCellPositionList_0)
      (raise (JR.newException "AbstractMethodError" "getOccupyingGeographicMapCellPositionList")))
    (define/public (jm_getSurroundingGeographicMapCellPositionList_0)
      (raise (JR.newException "AbstractMethodError" "getSurroundingGeographicMapCellPositionList")))
    (define/public (jm_update_1 _geographicMapInterface)
      (raise (JR.newException "AbstractMethodError" "update")))))
(define (GeographicMapCellPositionAreaInterface.jclassValue) GeographicMapCellPositionAreaInterface%)
(JR.registerType "GeographicMapCellPositionAreaInterface" GeographicMapCellPositionAreaInterface%)

(define (GeographicMapCellPositionAreaInterface.jinit_0 this)
  (void))
(define (GeographicMapCellPositionAreaInterface.jnew_0)
  (define this (new GeographicMapCellPositionAreaInterface% [jclass "GeographicMapCellPositionAreaInterface"]))
  (GeographicMapCellPositionAreaInterface.jinit_0 this)
  this)



