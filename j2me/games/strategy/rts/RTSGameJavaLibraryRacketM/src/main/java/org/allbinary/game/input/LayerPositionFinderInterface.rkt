#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2003 AllBinary 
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
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define LayerPositionFinderInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.LayerPositionFinderInterface")
    (define/public (jm_getLayerInterface_1 _geographicMapCellPosition)
      (raise (JR.newException "AbstractMethodError" "getLayerInterface")))))
(define (LayerPositionFinderInterface.jclassValue) LayerPositionFinderInterface%)
(JR.registerType "LayerPositionFinderInterface" LayerPositionFinderInterface%)

(define (LayerPositionFinderInterface.jinit_0 this)
  (void))
(define (LayerPositionFinderInterface.jnew_0)
  (define this (new LayerPositionFinderInterface% [jclass "LayerPositionFinderInterface"]))
  (LayerPositionFinderInterface.jinit_0 this)
  this)



