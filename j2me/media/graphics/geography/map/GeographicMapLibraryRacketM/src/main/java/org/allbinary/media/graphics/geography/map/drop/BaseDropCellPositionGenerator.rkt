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
  "../../../../../../../allbinary_java.rkt"
  "./DropCellPositionGeneratorInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./DropCellPositionGeneratorInterface.rkt"))

(define BaseDropCellPositionGenerator%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.drop.BaseDropCellPositionGenerator")
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.javaClass this)))))
    (define/public (jm_update_2 _allBinaryGameLayerManager _geographicMapInterface)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_isDropAllowedAt_1 _geographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/public (jm_processTick_1 _allBinaryLayerManager)
    (let ()
      (let/ec jreturn (void))))))
(define (BaseDropCellPositionGenerator.jclassValue) BaseDropCellPositionGenerator%)
(JR.registerType "BaseDropCellPositionGenerator" BaseDropCellPositionGenerator%)

(define (BaseDropCellPositionGenerator.jinit_0 this)
  (void))
(define (BaseDropCellPositionGenerator.jnew_0)
  (define this (new BaseDropCellPositionGenerator% [jclass "BaseDropCellPositionGenerator"]))
  (BaseDropCellPositionGenerator.jinit_0 this)
  this)



