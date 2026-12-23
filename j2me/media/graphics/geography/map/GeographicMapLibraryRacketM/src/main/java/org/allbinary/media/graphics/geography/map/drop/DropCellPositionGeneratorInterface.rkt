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
;; package org.allbinary.media.graphics.geography.map.drop

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define DropCellPositionGeneratorInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.drop.DropCellPositionGeneratorInterface")
    (define/public (jm_getName_0)
      (raise (JR.newException "AbstractMethodError" "getName")))
    (define/public (jm_update_2 _allBinaryGameLayerManager _geographicMapInterface)
      (raise (JR.newException "AbstractMethodError" "update")))
    (define/public (jm_processTick_1 _allBinaryLayerManager)
      (raise (JR.newException "AbstractMethodError" "processTick")))
    (define/public (jm_isDropAllowedAt_1 _geographicMapCellPosition)
      (raise (JR.newException "AbstractMethodError" "isDropAllowedAt")))))
(define (DropCellPositionGeneratorInterface.jclassValue) DropCellPositionGeneratorInterface%)
(JR.registerType "DropCellPositionGeneratorInterface" DropCellPositionGeneratorInterface%)

(define (DropCellPositionGeneratorInterface.jinit_0 this)
  (void))
(define (DropCellPositionGeneratorInterface.jnew_0)
  (define this (new DropCellPositionGeneratorInterface% [jclass "DropCellPositionGeneratorInterface"]))
  (DropCellPositionGeneratorInterface.jinit_0 this)
  this)



